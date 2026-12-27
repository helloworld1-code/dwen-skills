// route-finder (invented for this test)
// Copyright (C) 2022 Route Finder authors
// SPDX-License-Identifier: GPL-3.0-only
export const shortest = (routes) => routes.toSorted((a, b) => a.metres - b.metres)[0];
