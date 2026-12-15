Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 04134606A322
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 14:25:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=nFX/Ezd6
Received: by kanga.kvack.org (Postfix)
	id DD2616B00EF; Tue, 15 Dec 2026 09:25:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DAB0F6B05B7; Tue, 15 Dec 2026 09:25:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CC1756B05C8; Tue, 15 Dec 2026 09:25:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 699016B00EF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 09:25:24 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id E7A7CC06B4
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 14:25:23 +0000 (UTC)
X-FDA: 85546440126.21.FBB4B37
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by imf24.hostedemail.com (Postfix) with ESMTP id 35F62180018
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 14:25:22 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=linux.microsoft.com header.s=default header.b="nFX/Ezd6";
	dmarc=pass (policy=none) header.from=linux.microsoft.com;
	spf=pass (imf24.hostedemail.com: domain of ssengar@linux.microsoft.com designates 13.77.154.182 as permitted sender) smtp.mailfrom=ssengar@linux.microsoft.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797344722;
	b=ddPqC+HU+Mn3R04xB6AXEt6qPTx+JMztH76BWRLvGKFrURfz1HBKNfX5Y093x0FUwYdcMG
	FSIYZPlInJS2pZ4PShMb1hsbiZ/tkuDh+RbX6ZGKsb3ahwjvB4kiX20FsNUwDmxtLN44yK
	8GtO6POKDnjzgEHPbSUl30pjvo2fv+0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797344722;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bt+MKqH/s9+PYAxkzghVF8PtjC/ocZjeCZf+s9U2KQ4=;
	b=a389M1qscEUMA3uWgwHoBSmiyoOozEIGieXmiLqCK+BBFyGmY8JGLpK7LKmqoQkNF/Nkaq
	e8FcHCS+v7oa36SMM3vAeEyTx7ObQ6+cKmmKREQI/uVi/YCi+l9cfaMDUdkvANIcWjCFYv
	/u84z88wPVOg1X6KoLTwSysON0gQv6E=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=linux.microsoft.com header.s=default header.b="nFX/Ezd6";
	dmarc=pass (policy=none) header.from=linux.microsoft.com;
	spf=pass (imf24.hostedemail.com: domain of ssengar@linux.microsoft.com designates 13.77.154.182 as permitted sender) smtp.mailfrom=ssengar@linux.microsoft.com
Received: by linux.microsoft.com (Postfix, from userid 1127)
	id C610320B716C; Tue, 15 Dec 2026 06:25:14 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com C610320B716C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797344714;
	bh=bt+MKqH/s9+PYAxkzghVF8PtjC/ocZjeCZf+s9U2KQ4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=nFX/Ezd6wZYu4z3+9Vqu272HgcOHalqbamU965W9zKFQltUsgkaO2YCrsqrAls/b2
	 TqHNESC899V4RKXUef1EEr/qZ9D2NRFgJ5Q+I04FMs0kgI6R8pVcrqCz0kCTJYLLDe
	 d0zewo9IRwg2Qn+v1KuY/dcFc6UXATYLpV46ZbXc=
Date: Tue, 15 Dec 2026 06:25:14 -0800
From: Saurabh Singh Sengar <ssengar@linux.microsoft.com>
To: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: Evangelos Petrongonas <epetron@amazon.de>,
	Vlastimil Babka <vbabka@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Huang Ying <ying.huang@linux.alibaba.com>,
	Harry Yoo <harry@kernel.org>,
	Shrikanth Hegde <sshegde@linux.ibm.com>, nh-open-source@amazon.com,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Michal Hocko <mhocko@suse.com>,
	Suren Baghdasaryan <surenb@google.com>, Zi Yan <ziy@nvidia.com>,
	linux-mm@kvack.org
Subject: Re: [PATCH] mm/page_alloc: only take the pcp lock when
 PCPF_FREE_HIGH_BATCH changes
Message-ID: <ayFNytgu5iwYzmfT@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
References: <20261209140603.75745-1-epetron@amazon.de>
 <20261209175947.3155944-10-joshua.hahnjy@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
	protocol="application/pgp-signature"; boundary="QD7VrcliLnwGwVHV"
Content-Disposition: inline
In-Reply-To: <20261209175947.3155944-10-joshua.hahnjy@gmail.com>
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: sks9g4aoxo5wrtjdtystrfiu9apni6hc
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 35F62180018
X-HE-Tag: 1797344722-30324
X-HE-Meta: U2FsdGVkX1+XmZEShVDPUghkNmli8Mw2SsfB/4busBuMNbuyNsdPQuOaZ0OITN27KCaOblhXl921F3/tg+9JG7HAIflsAJ0OjXUzUS/ey2qwTFOGYzfNGWimxVEkAsv4pIZMAUTFwwjRURTx4RHq/j5BXjlvOzLCN/Yid+jE9Mqhe/4QI/k/Lkd2VEEjJ68iyZ8q+g0QX+AkrWU7sdOeMx49bdZeUDTrJuRjU04sGnq6a5hVpT19lNYuzU313s5zvcq5syuPf8QLrVuw2pV0P7P1Iaofgp9aKc8JRiMt26V5b7K9hzhi4y0CDrjaZNggcFUjLP7l1SIfHjvd3toQpcF0DeKJ0FidEcRLhKvloL7I2gyo9Va2QfE6BYjaFA8agwamDVikc3iZIZaMo34W4AjLupIrgr9csZpNThYPAxBndkly27dTe50y6GS6DesEEKprx9mJ5wegZiRzCuAUrvc2LtsGxjmRBd5MbLtOrxMWq8OHOJAmN1liCcYkner4fHdkgHNnpmecfS8+8bNDiTt/yQditPsidXwSGd4nqyUQfGW+y0UnuoGe+S/vuOUgraCqXliepFDBqBSf73m6kEnKsGTSYxzRs8MrtCL+jKqwTpnX/8nT5rWG3mPpANoeWBUQ8FUZLWhkHYVtIe7AkkK/ALpbMP85SEp6OaRvJVgFPCMDhUXp3rzUF0lA12snjgvcw8U5SIttH98aZcrMwqfRaqaC2Ku36nwao6ins7x4sGRoEmTROPHMIRbSl8hpv+nq93yXRUiLvCRYTpjbxI4v7EwtDle/Qrvo5+G/T0/Z1YLQcR6unuH/ixqKMvspsjsfFrIXufutzgJvEApD54gxQJ0xHli7WmNgBMgDprFfkSH7JTzPWTjdtJ1zQ01n5/FmY3vZVvRj7P0Ly9o+keALg7pvHVmjhZteaWJfQsz9UjmlYTLWW+f7HZr9xmrgk4g3dHRHMBuAT+iuUDA
 8KMb/K+G
 i0JyG/jUIbrKa8OtnWPYzanYykdm/CoUMrVsdsdOzs14/X+yKKOHBn9XI9uQZw9MkkRWIMzrslOrcwWysG32/ekiHtM83gDNJKqTjhbjPLuOcwrbZ68Uuin2bq33i8K4MOy3ZrL5VkzD9IQ2edMBxCTquC3650z1GLMlrkJ701oBNhUY++k5cRm+W0nYSMk3oEwcB28UzBqd9AWIzyMbhwc9VzXY9K5AaiYL7r3Kdg50us49l5HKoNcNW8VEdrY7HfiAzIdToKajaeLWeEKz5N80SISGyz3oN7ngwuKzrQeqo2wyi0QpDpkRhRu8DMH/zK+HB9NGY4NHZdEoOXTSxcgAk6VQM8LOKQqxjx6+OXpT4kI59xkQHZwoDH+FtCSDpHRIRkUIpBtAKXImqGiw7NCtZkr1XJX9pqOFX8UB0SVY/3mIw5bYJQWPju26FGrF8bLxFrqCO5aeX7stMymdQ7SZnFpORzygUWTYm6MFYtWtVLZUUIWrWyrdi2eEnCU48PBzBsH/l3zQ7AWD7MG7BAqBkajRKStfgyBNl707aPftMGERQBK0dhDs/Zl4Ie3U8YqnVjoeFEV4LQAbgAZ7XaEZQ8Q9fMIcCN+D04PDW8RrL3wIHJ8mDqU7ledb5q47k/hUDGJ7kqd1vkIBxrZK0NVdElg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--QD7VrcliLnwGwVHV
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 09, 2026 at 10:02:18AM -0800, Joshua Hahn wrote:
> On Wed, Dec 09, 2026 at 02:06:00PM +0000, Evangelos Petrongonas wrote:
> > When a CPU comes online, cacheinfo recomputes the data cache slice of
> > every CPU sharing its last level cache and calls setup_pcp_cacheinfo()
> > for each of them. That takes the pcp lock of every populated zone of
> > every sibling, mostly to set PCPF_FREE_HIGH_BATCH to the value it
> > already has. With Z populated zones, onlining the W CPUs of one last
> > level cache one by one takes these locks Z * W * (W + 1) / 2 times.
> >=20
> > Commit 5cec4eb7fad6 ("mm and cache_info: remove unnecessary CPU cache
> > info update") limited the walk to the siblings. To avoid the locks as
> > well, compute the flag first and take the lock only when the flag has
> > to change.
> >=20
> > zone_pcp_update_cacheinfo() is the only writer of the flag after
> > pageset setup. Its callers never run concurrently: CPU up and down hold
> > the CPU hotplug lock for write, and the state setup holds it for read
> > plus cpuhp_state_mutex. The free path changes only
> > PCPF_PREV_FREE_HIGH_ORDER, under the pcp lock, so the flag can be
> > tested without it. pcp->batch is not written under that lock, so
> > reading it first changes nothing.
> >=20
> > Also add a lockdep assertion for the CPU hotplug lock.
> >=20
> > Signed-off-by: Evangelos Petrongonas <epetron@amazon.de>
> > ---
> > On two 193-CPU arm64 hosts, each onlining 192 CPUs one by one after
> > boot, cacheinfo_cpu_online() goes from 36 us to 31 us per CPU (median).
> > That is 6.9 ms to 5.9 ms per pass of 192 CPUs, based on the cpuhp
> > tracepoint times.
>=20
> Hi Evangelos,
>=20
> Thanks for the patch! Just out of curiosity, I was wondering how you
> discovered this optimization opportunity / if there was a concrete
> usecase where this would be super impactful.
>=20
> It seems like we shave 5us per CPU onlining, and in your analysis for
> 192 CPUs that's 1ms saved per boot, which could be saving...


On bigger x86 systems this costs a lot more than 1 ms. I ran into the
same code while looking at boot time on a Hyper-V guest with 640 vCPUs
(AMD EPYC 9965, 20 L3 caches with 32 CPUs each, 12 populated zones).
With this patch on a v7.3 based kernel, cacheinfo_sysfs_init()
on that guest goes from 298 ms to 285 ms (mean of 3 boots each), so
it saves about 13 ms there.

For the boot case, I went at it from the cacheinfo side. While
cacheinfo_sysfs_init() adds the CPUs, it skips the sibling updates,
and once all CPUs have been added it updates the slice size and PCPs
of each online CPU once, with memory hotplug kept out. That leaves
640 * 12 =3D 7680 round trips. It does the same for the scheduler's LLC
size, which cacheinfo_cpu_online() also recomputes for all the
siblings. On that guest, cacheinfo_sysfs_init() goes from 298 ms to
245 ms. I'll post it as a separate patch.

That doesn't help the case Evangelos is after, though. When CPUs are
onlined one by one after boot, the shared_cpu_map of every sibling
grows each time, so the siblings are still updated as before, and his
patch helps there. The two changes don't depend on each other.

Tested-by: Saurabh Sengar <ssengar@linux.microsoft.com>


On a separate effort I also tried to parallelize cacheinfo_sysfs_init()
in this [1] RFC which bring down the cacheinfo_sysfs_init() timing by
75 ms.

[1] https://lore.kernel.org/all/20261212124607.1623011-15-ssengar@linux.mic=
rosoft.com/

- Saurabh

--QD7VrcliLnwGwVHV
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYIAB0WIQSOqWrMiH3/c1LKmklbHLbp+maJpgUCayFNxgAKCRBbHLbp+maJ
piiXAPwKXyUTM7QNdBtfm1P3Qz3VOsR6vPUDyh9iPs9mSUZWcgD+K9QEWT5BjKq4
QY1T9EKZxB48k5nR2odTvNIbsvaARg0=
=W0wJ
-----END PGP SIGNATURE-----

--QD7VrcliLnwGwVHV--

