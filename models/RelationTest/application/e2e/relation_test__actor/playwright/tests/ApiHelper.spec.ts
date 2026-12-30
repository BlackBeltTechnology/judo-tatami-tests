import { expect, test } from '@playwright/test';
import { ApiHelper } from '../helpers/ApiHelper';

/**
 * The actor API is served from the same origin as the actor itself on both
 * engines. Accepting a foreign host here would re-admit the defect where a
 * local run observed — and mutated — a remote deployment instead of the
 * Karaf instance under test, which is why the runtime actor config now
 * derives its base URL from the serving origin.
 */
test('accepts the actor API only on the origin serving the actor', () => {
  const helper = new ApiHelper() as unknown as {
    isActorApiResponse(page: { url(): string }, response: { url(): string }): boolean;
  };
  const page = { url: () => 'http://localhost:8181/RelationTest_runtime/Actor/' };

  expect(
    helper.isActorApiResponse(page, {
      url: () => 'http://localhost:8181/api/RelationTest/Actor/Actor/transferObjectA/~list'
    })
  ).toBe(true);

  expect(
    helper.isActorApiResponse(page, {
      url: () => 'https://tatami-tests.judo.technology/api/RelationTest/Actor/Actor/transferObjectA/~list'
    })
  ).toBe(false);
});
