Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C2109606A325
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 02:45:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fKpJursP
Received: by kanga.kvack.org (Postfix)
	id 0D3F86B05B0; Thu, 10 Dec 2026 21:45:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 085586B05B1; Thu, 10 Dec 2026 21:45:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EDCBF6B05B2; Thu, 10 Dec 2026 21:45:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 881E36B05B0
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 21:45:29 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 0578D8091C
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:45:29 +0000 (UTC)
X-FDA: 85530161178.14.1F6B160
Received: from mta1.migadu.com (out-171.mta1.migadu.com [95.215.58.171])
	by imf10.hostedemail.com (Postfix) with ESMTP id EEF6EC000D
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:45:26 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=fKpJursP;
	spf=pass (imf10.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.171 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796957127;
	b=CBkSqFSfM/bjk9lswYhF0dpSdpaKQtu5/i80f3kD6RlKEbJB63lIejV/LydsY3+CqGr4Vz
	6Ec9uFoX9BAWsjD9cEc19pNQjLvLLWxwyopGLkUw6TyKsdHZjFOq7ZQioUoqB+Atrsg1z9
	+TPbys2O4Sc73Hndv6T/ekSVR/AYFsU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796957127;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0u4uijjyqsCfTG7Le150Z+BcBkjXHCqU8SZti2H/d+Y=;
	b=HcX3doHBGSEaswrUV2VwSRT7IDlJJkf1gVwuvyGRORY2rf6rY7xSuKbG7w2523L8vhIo+Z
	x7q71RFgiowd+Sh2kRBi96yCgOVCl8XGoBcSWB1R4Wr3ueVMIsYFHJU5i8Wli2PxG+6RqC
	+tChHE9EQVim9UTpG9AUxzpWdren4cg=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=fKpJursP;
	spf=pass (imf10.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.171 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=0u4uijjyqsCfTG7Le150Z+BcBkjXHCqU8SZti2H/d+Y=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796957125; v=1; x=1797561925;
 b=fKpJursP9j4rWEpU48Njyvho5G9N/xQE8JASnWk739FmhQ7ZEkBTpTGRO0QvtmDIQCKxuu0p
 FUz5VjRkfHAlns8QP6tat7Qt/UucmZpGwUrWjQiOTeATsf1NA9cHQguUtSKAmO8ngTaPLQb7Sdz
 zY8jqCwZTfEvwND5v4oBsbkc=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id fedc50542f9b7d62;
	Fri, 11 Dec 2026 02:45:23 +0000
X-Mizu-Trace-ID: fedc50542f9b7d62
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v2 1/2] mm/shrinker: keep the per-memcg shrinker units in
 an xarray
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261103-b4-prep-vstor-144717-per-memcg-shrinker-units-on-demand-xarray-v2-1-cf9b836859c5@virtuozzo.com>
Date: Fri, 11 Dec 2026 10:45:08 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 Dave Chinner <david@fromorbit.com>,
 Qi Zheng <qi.zheng@linux.dev>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Michal Hocko <mhocko@kernel.org>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Harry Yoo <harry@kernel.org>,
 linux-mm@kvack.org,
 linux-kernel@vger.kernel.org,
 cgroups@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <299DF8E1-3DA7-460B-A6BF-0A227919B88A@linux.dev>
References: <20261103-b4-prep-vstor-144717-per-memcg-shrinker-units-on-demand-xarray-v2-0-cf9b836859c5@virtuozzo.com>
 <20261103-b4-prep-vstor-144717-per-memcg-shrinker-units-on-demand-xarray-v2-1-cf9b836859c5@virtuozzo.com>
To: Konstantin Khorenko <khorenko@virtuozzo.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Rspam-User:
X-Rspamd-Queue-Id: EEF6EC000D
X-Rspamd-Server: rspam03
X-Stat-Signature: 5qmde9m8risbtw7fwa5rep4fwfgafana
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796957126-230440
X-HE-Meta: U2FsdGVkX18qJROWAHFIAhd6mp0pFF8LpsOUyKdCkYb7NgyUqI6RCbaUDH29J+gdczCTbxv+rGbl7/ilOn2izKyxv1VQD624WyznKen+2IGh+qqOz1iApVaP27v7zgzi809yi+8hCcCGyt/UvtvfYNrb697RYs3USwvXInJTyHMXnW+3DWpiYvhPkh3W/uTr5CnXP0mRvuNgcrO2txsnGS5KI/xMSI0Vh+iq/O6djC7vsIWmdj+DPYMVIiVAnvglUv0SmwBMvhuYtNFWTk2dhmGhGHxRUgGsWgLMn9a1fW1oYcCjpzwgrsDVRqOvSnXJZYoFsmbYUXfypezGftDL+/JLQWHUR0D7+07O00vWoacqBtY+HieGfj0Pi/riSLu5oBL+UQIrT9m6jwlDpVXgqNV9G86H0UViMwSUijtF2pjrMtSia4KIMgEzXtuWeAavDjkZamkQzEIJWtlgAIVSLFGuxg6+jzFs2O4KFotk3rMoxQd93aLUL/iGP8yc/3unvK0u45lMtbYBjHSB5O0BYGxjWegVDQK5Lj6A6l3h9O48s4GDDBPBPcGnKkcDHCm58ZOiN0ErBWUenKVWaiBMS4jIfrZCG+hZCeVAKZL0bvP8owYvJjtAK/2f6rREfQGPnl0uG4vxx9uFWPZXsyPb/VinGQAJbtzfwZ0Nzv7NvQqK9rDSvaWHYhqn2nAJZ22xnWsOBW9TXxpmciPJ0BEe7cU9VgqDekIaUyNTYc24n+jaqHgtiRLrqRcJ/IZ0lqH02xCDYHJMyBzPFCM2ZLo+MmOtbsKYf3ecY3jOTbd1LpiA06QiTEO4R2rmRhXZm4UG2XAcwT0RWBU5rvYkOQ0wOH3YaXtFwqMVKYchFzm7n1KJnBEs6tPswMg1jm/dAf3Gndp+KPEodf447hknqTix49gw4gnK6yy3erd2Ozz+dntItMYCO+f19i+UcQ1Zr3zXXDqwQCkOlVAFy/PLG3o
 XGhClRRh
 vDGqFRBz4E5A7gBfA6VEzsXZQt50NqqKNsJgDkvDHxjzZ0UYV1KiO8DyonfyuAjlhJCDXMnZ7JKRwexbphqZBBRi+0ZuI9dpouTjGxuhZI1o765/qdoriLBsCkVc62kskzMthr7y2Uqtn693n2gGsjp3/cedbGJzLY/2CQjRpzKcUr6Zoj8iv3cy4soAzRizNXCY7X6nYPR7Btea4F1qnWZIN481mnP1wyWdr8Qpw8HrLXdlMT0h/vmIDCgP5gOt8N/5Coma8JLy+M6gVbBfKyEWZ0/OBXvNVoZQJwQK7Zh7c5qb/5xTi4Xr+1jOmd9aKPD6IKYKaHyLuSNrkT508LjeIcz5caomajgWgA3tMg6qn0v9UNEnbk0GnZ8YRmmYugvs6X4zY1HxKkMFdp/DpRJ5Dwa0wCSsIaowu3rzBvbHjATf2MWv/jKMwGmxl3ctHLzTlcusEcLhwPK7J1kul+ZNhYJ0hmop007SxNy+IZxfRUd5VYP7Gxx35vydbSq1S6FzKFMSeYjNBYUPPGOx8Ia52XWN7tXCAz4yB
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Nov 3, 2026, at 07:13, Konstantin Khorenko <khorenko@virtuozzo.com> =
wrote:
>=20
> Every memory cgroup keeps, per NUMA node, an array of pointers to its
> shrinker_info_units, sized for shrinker_nr_max ids. shrinker_nr_max is
> the highest memcg-aware shrinker id ever handed out; every superblock
> takes one, and it never comes down.
>=20
> Keep the units in an xarray per memcg and node instead. Every memcg
> then holds just the units it has, not an array sized for the host,
> and growing shrinker_nr_max touches nothing that already exists.
>=20
> The units are still allocated for every memcg up front.
>=20
> Signed-off-by: Konstantin Khorenko <khorenko@virtuozzo.com>

Hello, do you have time to respin a new version?


