export interface Galaxy {
    name?: string,
    real?: string,
    constellation?: string,
    nakedEye?: string,
    magnitude?: number,
    originOfName?: string,
    discovered?: string,
    astronomerName?: string
}

export interface Creature {
    id?: number,
    name?: string
}

export interface Astronomer {
    name?: string,
    dateOfBirth?: string
}

export interface Star {
    name?: string
}

export interface Planet {
    name?: string
}
