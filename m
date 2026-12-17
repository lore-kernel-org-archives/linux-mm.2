Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1303A606A323
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 20:07:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mY+SiyN+
Received: by kanga.kvack.org (Postfix)
	id 0FD206B05CA; Thu, 17 Dec 2026 15:07:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0D4BF6B05CD; Thu, 17 Dec 2026 15:07:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F2AEE6B05CF; Thu, 17 Dec 2026 15:07:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C9BEF6B05CA
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:07:35 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 57A8C16042C
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 20:07:35 +0000 (UTC)
X-FDA: 85554560070.26.14C70A5
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf13.hostedemail.com (Postfix) with ESMTP id 9BE1620016
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 20:07:33 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mY+SiyN+;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797538053;
	b=qpOYctZLacOhr1INOulvTsIgGgMQ+MlYQW/JLX/7SX1xqYuz6GNQmm0XGk3ZPVx8NpzlY7
	dGsLCEGm9MQ6F+ax13JtvahzI4mN+tOBnXjSEhRi5wW1k5BrHmfchPSoOwWBHuLHga8Jvx
	1II1gJvHe792BfudBLPy9Umf0ppW0uQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797538053;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=UkbApr7zb6aCXk1EI9VWoi4BITAIHkspAcIA1RVReq8=;
	b=3xh21v7V8BlSFOPN8fwK35H4b2MgJcO7Jin5Y8t2kagHrCW4PacGLxZxu2NKuC/30sv0GW
	fE/xuW9Iz2ZHfhkpCj0+xlAOAs+69hhlDWf29H8RKe0PXWEVQNQ+oBrfa5GfqfEpkwgGRP
	Gcm7YaLzzORyXvIC4WhPdVynN8UBGlk=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mY+SiyN+;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CE1B9605C4;
	Thu, 17 Dec 2026 20:07:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 209861F000D9;
	Thu, 17 Dec 2026 20:07:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797538052;
	bh=UkbApr7zb6aCXk1EI9VWoi4BITAIHkspAcIA1RVReq8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mY+SiyN+LC/WXUGWoe10MF7f91mf+SSnPHfx6jnjWGp0pneVjiYB5ZfCPmJFhoQd9
	 cpSu3hyArcZxVqXqolTUzBSgb8D0aQ3jbZbLyxcnih0QmdUTQka4wpElxP64ncOM9v
	 /lnmX17r9AB/rx7FF9/RobOzDKFjxFiPNqdBePKs5jTwzDdd27oeBRTNJWsKpelp17
	 250hQ+8Ynsdj10Qk0PoCSjfs7FqzGAsv+nCTZVHdE1xIXGlfCVF6/3/qyCk61/cfGI
	 mBf7b7KrWj6aKcP01eAvamJvPJVr+8cZjUA4wXvV67W/diGw7ZznEIaViy/YGHXfjt
	 kark0oeV0nspg==
Message-ID: <sashiko-outbox-276117@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH for 7.6 05/26] mm/memfd_luo: mark restored memfd folio
 rmappable
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zi Yan" <ziy@nvidia.com>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: "David Hildenbrand" <david@kernel.org>, "Lorenzo Stoakes" <ljs@kernel.org>, "Liam
 R. Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Suren Baghdasaryan" <surenb@google.com>, "Michal
 Hocko" <mhocko@suse.com>, "Johannes Weiner" <hannes@cmpxchg.org>,
 =?utf-8?b?TWF0dGhldyBXaWxjb3ggKE9yYWNsZSk=?= <willy@infradead.org>, "Hugh
 Dickins" <hughd@google.com>, "Muchun Song" <muchun.song@linux.dev>, "Oscar
 Salvador" <osalvador@suse.de>, "Alistair Popple" <apopple@nvidia.com>, "Balbir
 Singh" <balbirs@nvidia.com>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Barry
 Song" <baohua@kernel.org>, "Brendan Jackman" <brendan.jackman@linux.dev>, "Byungchul
 Park" <byungchul@sk.com>, "Dev Jain" <dev.jain@arm.com>, "Gregory Price" <gourry@gourry.net>, "Harry
 Yoo" <harry@kernel.org>, "Jann Horn" <jannh@google.com>, "Joshua Hahn" <joshua.hahnjy@gmail.com>, "Kiryl
 Shutsemau" <kas@kernel.org>, "Lance Yang" <lance.yang@linux.dev>, "Matthew
 Brost" <matthew.brost@intel.com>, "Nico Pache" <nico.pache@linux.dev>, "Pedro
 Falcato" <pfalcato@suse.de>, "Rakie Kim" <rakie.kim@sk.com>, "Rik van Riel" <riel@surriel.com>, "Ryan
 Roberts" <ryan.roberts@arm.com>, "Usama Arif" <usama.arif@linux.dev>, "Ying
 Huang" <ying.huang@linux.alibaba.com>, linux-mm@kvack.org, kexec@lists.infradead.org, dri-devel@lists.freedesktop.org, kvm@vger.kernel.org, amd-gfx@lists.freedesktop.org, linux-cxl@vger.kernel.org, nvdimm@lists.linux.dev, "Pratyush
 Yadav" <pratyush@kernel.org>, "Pasha Tatashin" <tatashin@kernel.org>, dsterba@suse.cz
In-Reply-To: <20261216-add_pg_folio-v1-5-ee31b3b253a3@nvidia.com>
References: <20261216-add_pg_folio-v1-0-ee31b3b253a3@nvidia.com>
 <20261216-add_pg_folio-v1-5-ee31b3b253a3@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 20:07:29 +0000
X-Stat-Signature: 3mi7hkkwkt9jhmfkores8udgss5bbp3d
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 9BE1620016
X-Rspamd-Server: rspam07
X-HE-Tag: 1797538053-572192
X-HE-Meta: U2FsdGVkX19JTPU95WzuySFZHUiYIHcjClTcqLX7lw66xFTAAtd1yKb16POpdzS3HAZuTZ8xC/dSzSii2V4yuBOQdEpwr5gg3C5b6bnzbb0TsrkSaHlbokmVqmVdmZz2Lsr/EPLj8MHUxPtfGQm2ziPYGDuq5OFu7CBrWFrZ13L5O8rq73qsnN6iIK0nUTX2XHMwFJO5yeRDrQIXr3wubV06vCkjmSoUYCcuj6NNBD78cfg7HR7/adDCd75XIwfpc8sXU83nkARhPgXFenlH6SSWb6y3OADHvQINxAQSGDvZQmD8mNYYscHuYnLoypdpRt59g9HrAdJCGE9tlC7mnSqfc3WVIDHdyEnxERdT2QDYKzEwfXPEZAMg/Vrs96o7peGbybQfY6Kqh36pW7dL6qMSGBNty5uyC/RcGYbFxezxHn1wkD+cuqw/qYK5lnyQwURzGaOLG1i1d+suNYQ8rj7/a2ANe47l9o/dx11eFO77V+glOTmQe9yfddEtRyneOkDR1ZHsWBHZZ3xw43MoEQv2L1S0db87s9XwTLLhCefQer7Pi9BIsBmRZjP5lhTVxzsU//AyS53zEHMIC6A0VJvK0m4/wht/tHOQ/m5aVPkt4Wszi5rtVh1xz+MlsdKqwUy4YIzePHv2m4Pg/8bzCKniexa5q4ZkTfGf6/YZYM75D9RClOnCazeUkhrq6vhQkcum3NdSi4B8i/Vst/1otyMC5iOqP8JBFXlsrvzNvC3vb6Amlf0W14dfWizYcZuXtuQwm+GSd48tr9sDSIj/8OM9eezj+twboIt7SkJvWad97K/5z4vm/AJPESzQEUdBYxOLz1JysDLFQ+qV0ym2fkYOb9wbc8bL38eYxHiPMtGDIxD//ddV7vVM15bv93/+5OzETsTiEEvX7Qbn/rjEBMfS5glMBvLvjDpwoi/TsRGaU5reEcoCd0G5pvy2QCJ3agBMf3Mx/QobkVXY3Gu
 WI9IIjK3
 ZmxoI6NDR8tQiQXDFD8peISbXH1Vu5nwak7CyOHEd7g+D5XOMXLRU1cMsLWvSGGJqu3LkoBevr0dyWdgzJlSMvX4bqJyls4J6ujq6K/N4AnLWPSLC8/JGqxqVNDcZr5PYxD+pz96bNRvFDtFSgoAZ/XBA0GjanwbCnOZPDrZ9JBMBpuATLbX26fXYvIzG2obpa4b2ZMQWMKboMiUfSkbp26W34eCtT5DqtkGGqqjvQh8uwAHBjDgc8KadfrnAIT3Ee74rDek8RZse+ohShgKS/4WXaXvNfZ+HaqV48yskkU06ybvOSnbb3QbUvcIoLm9UfnVPfvG2UhM0VH8SUSgQcqzqhu9TfKKMJDo+bN13kYJiKoKVSf5GiA4wgdq1fCkWRJ7Iu3QHArnuEMHkb3hJhaWF9vnNE2vcU1PD66JLfHB1IUGb9RACBu+MP+nyOj9/EbWRjIVjJ46ckxvvv/fy5XM/jpNYeKmSCC8Dxqf2MP/DRYh+7JwSOJeNZ+oyoT8Q2V5TE63sAADs+gZh4MOQsUSNLmOSlCZIf+BKKEb6p6QQLB6pk0jeyYdmU78Ssn8DrGJTPtE8I/dOMm5bzos9r1cvOSFVYciQ+mzHTsvsdeJYNjZNFucwcsBeJoHCVZPOr0nLobWFMiY8yh75T7aUClWIyCPlbityGKTPo9JrruAEQXFExFd2sl3mOEuHJKEPJ4BMEl7z/1ZvyrQ9CCUQQV5Ib2c1e9gSrLv+5pfBICvNXtdNofnXQPovIH3pYDY4sJ8b3R0Vif3Jbc5DH7sJTHUPGrEv/j70PDOb+mk5bjP4jy+IWMgqmlSbbIgCftLw60X7otzd0yOlaEqL0tvlVPwaKwy/m6qw9NKnPFRv5TgVrjqrBZqnYlDP/rkOI60kfqv8iitpMa5X2xM1C7G0DApNhvIJZYhX5bzRZVp2K8YrRQhr5Cv1wdr8Mg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm/memfd_luo: call page_rmappable_folio() on unfrozen folio
--

commit cd077d435727e4964839ee786fded0cbf4cc16f6
Author: Zi Yan <ziy@nvidia.com>

mm/memfd_luo: mark restored memfd folio rmappable

This commit calls page_rmappable_folio() on folios restored by
kho_restore_folio() in memfd_luo_retrieve_folios() before inserting them in=
to
the shmem page cache.

> diff --git a/mm/memfd_luo.c b/mm/memfd_luo.c
> index 6b68220275ebe..52051dfb5d53e 100644
> --- a/mm/memfd_luo.c
> +++ b/mm/memfd_luo.c
> @@ -441,6 +441,7 @@ static int memfd_luo_retrieve_folios(struct file *fil=
e,
>  			err =3D -EIO;
>  			goto put_folios;
>  		}
> +		folio =3D page_rmappable_folio(&folio->page);

[Severity: Medium]
Can a concurrent PFN walker observe this folio before page_rmappable_folio()
finishes setting it up?

kho_restore_folio() calls kho_init_folio(), which sets the head page refcou=
nt
to 1 with relaxed set_page_count(page, 1).  Calling page_rmappable_folio()
afterwards leaves the folio unfrozen without a release barrier, breaking the
contract from commit "mm: mark folios rmappable before unfreezing them":

CPU0                                 CPU1
memfd_luo_retrieve_folios()
  kho_restore_folio()
    kho_init_folio()
      set_page_count(page, 1)
                                     __damon_get_folio()
                                       folio_try_get()  <-- missing flags
  page_rmappable_folio(&folio->page)

A speculative PFN walker such as __damon_get_folio() can acquire a reference
before PG_large_rmappable (and later PG_folio across subpages) is published.
Keeping the folio frozen until page_rmappable_folio_unfreeze() runs would
close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-add_pg_fol=
io-v1-0-ee31b3b253a3@nvidia.com?part=3D5

