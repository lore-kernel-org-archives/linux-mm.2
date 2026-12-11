Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 98434606A31D
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 10:44:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hbzTb1t2
Received: by kanga.kvack.org (Postfix)
	id B58946B05B9; Fri, 11 Dec 2026 05:44:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B0A7B6B05C1; Fri, 11 Dec 2026 05:44:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A20AC6B05D6; Fri, 11 Dec 2026 05:44:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 7EDF56B05B9
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 05:44:19 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 0FA81120983
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 10:44:19 +0000 (UTC)
X-FDA: 85531367838.07.0182789
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf05.hostedemail.com (Postfix) with ESMTP id 670B6100009
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 10:44:17 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hbzTb1t2;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796985857;
	b=XdNkevCDcnjrjIDGmzQQCh9HjQH3PPmDUzl/I+zdASaW5czRV8jkvepSwzi7TwktgG6elJ
	QYX3qpK6LFoQAmRr8HaHlAw5XRuhuOv6IkdVozLgvayPzfxQerc5Q5yi36NbzBxNUPvPSH
	fbU7yUO6GcnKKlI1fn2fjchVqJvYx7Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796985857;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3ffm3L+Le0XM+cKzi2coK5mv12CQq2PWgUePD9S5s3M=;
	b=EuTxfGrTLwcAEkq3Dm3eRYmpgZEe2Ou+07sGwBcII/rdLyRT4Vu5UCJ+iPodkc1ehRIMQB
	fWN456WUHQCbJVDljL09ErU60gQGOGJnTWluQzB5VcUByxP5+MFm1wlVDR2dlVI6EUrWvC
	BqTBplyFGvsMhYfQuAeqPKiWbCngOdQ=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hbzTb1t2;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B1FE3628B3;
	Fri, 11 Dec 2026 10:44:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 881771F0092B;
	Fri, 11 Dec 2026 10:44:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796985856;
	bh=3ffm3L+Le0XM+cKzi2coK5mv12CQq2PWgUePD9S5s3M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hbzTb1t2Jgc8YYUAmKrxK0i5sdur24njIvu8+yBe/mgFFhsQ4reh8Ey16wfcHRA/e
	 +ZGeSPFr2nY/6ezqYP/d91d9KwTGGjxzSlTi+pXNlr6bVYO/C16fG/IXExeK+y3+6l
	 yhdo8ovwlGI/rZ6iGi36KyPaZ0j8zItbNBRTI+usfd/p4CaCjBuJargR+mnnPkEC14
	 hsOFZF6COu1W3tK0m4iMWYwCJ/CCfPpCMHdweSwZWEETOwUhfsBsvy55iMYXYdvwE6
	 UWFWqhEnbY5GquuVjIo8Jzy4p8Qn0x2fQM3/82bUMNrwUqYNgvYXU0jUUkCHbHxrD5
	 AXvrc3WCQ31Rg==
Message-ID: <sashiko-outbox-263135@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] kho: allow disabling KHO at runtime
Reply-To: sashiko-reviews@lists.linux.dev
To: "Avi Kivity" <avi@lists.scylladb.com>, linux-mm@kvack.org, kexec@lists.infradead.org, "Alexander
 Graf" <graf@amazon.com>, "Pratyush Yadav" <pratyush@kernel.org>, "Pasha
 Tatashin" <pasha.tatashin@soleen.com>, "Mike Rapoport" <rppt@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Suren Baghdasaryan" <surenb@google.com>, "Michal
 Hocko" <mhocko@suse.com>, "Brendan Jackman" <brendan.jackman@linux.dev>, "Zi
 Yan" <ziy@nvidia.com>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Pasha Tatashin" <tatashin@kernel.org>
Cc: "David Hildenbrand" <david@kernel.org>, "Oscar Salvador" <osalvador@suse.de>, linux-cxl@vger.kernel.org, "Avi
 Kivity" <avi@scylladb.com>
In-Reply-To: <20261210-kho-runtime-disable-v3-2-8ea70b1b94a6@scylladb.com>
References: <20261210-kho-runtime-disable-v3-0-8ea70b1b94a6@scylladb.com>
 <20261210-kho-runtime-disable-v3-2-8ea70b1b94a6@scylladb.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 10:44:15 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: 670B6100009
X-Rspamd-Server: rspam03
X-Stat-Signature: 4kwhdwm7ty61tp8ageoj6965kg8rfzr9
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1796985857-615579
X-HE-Meta: U2FsdGVkX1+bbgh6xBphrVcQ1NM2hJ5hXWHFXYHltGjGZNZXdkQ2pyvzZ3dGOScrzvHcuqKYtr7fV7bLLrWIi0xwZL4qq7q1gZZtu0u9G8xGt3MMg0yffQpp2aQYPg4BvMqz2VWjL/5VHHFcIEHzMYvAqs7fqYXYw8PUx6g+HbPbJRMZYDimuddntqbiRhGY8PFskpZP+PT35t0e/cCEinm+nEaA1VrBaByxMyDx6FTJCiIJUzg/StKLJDo0ifVRIWsDfBCk/ymRTyEEV1WsihnBpIzNpspmI8XsiuKahCPoTtaoSK12tNROHF6W+Na0Nj8cBd/7hVQKviwdyC1TVeJhM/uy518N4iiwxIkGAF8VQlIp633ue8hX5EfVn1mIaZPH792wapjNRo9ElOWjDgep8GysztvTJcKgVyaqYmd5x0X8g3Kvea7qUGethJHx67aqD7yA5CgUXHkWy5Q2MSo4MllMBmwSfMQg8Ft0FI5vuuY1L4n4qapPJf46j8U8od3tJ1oGuE6wkt4WEuZQkrpFWXLYthhrFrcAV/uswMGazQXvYSJmAsKGExwMUuMGmtT+qt+Ct0sWhfyMt+RM3hRbZI/8o4QOpMlx6EJrGm8m/MNydNbgwl3b/9JRtFozrGB4LC1BJPARvI/FvFZL7Cb3zucVgiYIYA3bB+ChHQjuqKVNUcbYC4TKStCugOa9ADT3uEYJu5xFE6mgZBNJeS8yCpRo5pro1Ku26zqz0rDtU/PGssnhEuoGVxAP6jFnCnU1Qd3vGzHDkcA8u4o0fWCdFaBdGTff1NzW17llZSvU+EXZDqQDxrjI2V8X/j/fKE+3bLIe9w7pL2bm7wNTlr2UTtiIicA3+Lq2laU2NYktR8X28qcDFYkrhqBcPlq69drpirk18CRprn4tMeCYoGjZVFXbJKuGWXykGM3FQ7f3T4Rnfk3Lvl9JHU9bmSg0WTdgMpw4kVFJyOorML8
 iUNgsOyz
 MPvAHzWvEKY28t17lN0WOzSjyzpNg30mY6cHTTQJtQuqSRFgge8t6K4933h9T52uSil4TSiavKLb9iYF3+BlLanmjs2wp1fVUC89zICu3v4+zzZ0v323XORjNwPnTnrZcpWrnVG2l78EnqelJxBI/+JCqEFjJIMfnhEx+xprBbkPnuptaU8Cm3WCRXzewi8CMZqIRHHhR2OVyhGyyGcTs6wKBWsDfhg6OvRacg41oWkabOG+h43qUqpnpzZ0hvN6jDV5mCWMZ4phKt65v9YbqhJJhH6skk3//k8aqRNowkMYCP1xwwXDcyfz1TTtof1cYB4m+SydNbei9UBDFj07auYjmgkqVFjqP36vm5vCmGD8rTmYz2yuxeQlmXl5vjZdAx5LatJ1x7r49cmDOoJLWuqwviIjFfBWizaIOMmt4dsQuTYiHh63LfhUjZLuKH5eHMeF20FaGNC7tsDZjY5RYqoZm/nyfTuPatELKA5S1UoQHyUK9vDEHjmY5WuWLg73WVd9H4R05W5sYb9oxyt06pSK4p/xMkx54QMthKLatPRuVEvCaYUPiM0/DZa+Ktw40TG3fEbIZ4EelbMM0yQdsrHJ+bxbxneW7I7A/jMEQAKgTWTnfqK6TYorgMrr0YCDNYCHGb11y0WNFxDlKJ1GXDHe7YQzyCnx5WbAhjwGe72ghBdx7ZEbiJVG210bri4rxqMb1j9cfPWixx7R3H7HDo0SLLwSya+Z4dkm4Th3Bfa0/i0KWucUbp29epLMrDTyyFoMN5YYT1/sAZz6pAkNffy/knvoyCImZY5UaMSKYwSK2ji21cuRq7dPPng==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] kho: kho_disable() leaves incoming KHO bootmem trapped as CMA
  when kho=3Doff
- [Low] kho: unmarked totalcma_pages and zone->cma_pages reads race with
  kho_disable()
- [Low] kho: kho_disable() mixes guard(mutex) cleanup with goto
  out_unlock unwinding
--

commit d211e64c91efec907da03a3f3ce89c9dcb122247
Author: Avi Kivity <avi@scylladb.com>

kho: allow disabling KHO at runtime

This commit adds /sys/kernel/kho/enabled so KHO can be disabled at runtime,
converting its MIGRATE_CMA bootmem areas back to MIGRATE_MOVABLE via
release_cma_pageblocks() and updating totalcma_pages and kho_bootmem_cnt.

> diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
> index 15fb892a4412d..6845db223391f 100644
> --- a/kernel/liveupdate/kho_core.c
> +++ b/kernel/liveupdate/kho_core.c

[ ... ]

> @@ -2205,3 +2221,154 @@ int kho_locate_mem_hole(struct kexec_buf *kbuf,

[ ... ]

> +static int kho_disable(void)
> +{
> +	unsigned long released =3D 0;
> +	unsigned int i, cnt;
> +	int err =3D 0;
> +
> +	/*
> +	 * Held across the release of the bootmem areas, so that a concurrent
> +	 * disable or a read of the enabled attribute only completes once the
> +	 * bootmem areas are fully released.
> +	 */
> +	guard(mutex)(&kho_disable_lock);
> +
> +	if (!kho_enable)
> +		return 0;

[Severity: Medium]
Can this early return leave incoming KHO bootmem trapped as MIGRATE_CMA when
booting a KHO target kernel with kho=3Doff?

On a KHO boot, kho_populate() sets kho_bootmem_cnt and free_area_init()
marks incoming bootmem pageblocks as MIGRATE_CMA regardless of kho_enable.
kho_init() then accounts them in kho_account_incoming_bootmem() before
returning early on !kho_enable (and similarly skips releasing incoming
bootmem on its error path).

Because kho_disable() returns immediately when !kho_enable, writing 0 to
/sys/kernel/kho/enabled succeeds without releasing those pageblocks or
clearing kho_bootmem_cnt, leaving incoming bootmem unusable for unmovable
allocations.

[ ... ]

> +		for (pfn =3D start; pfn < end; pfn +=3D MAX_ORDER_NR_PAGES) {
> +			if (!kho_intersects_cma_area(PFN_PHYS(pfn),
> +						     PFN_PHYS(MAX_ORDER_NR_PAGES)))
> +				continue;
> +			released +=3D release_cma_pageblocks(run, pfn);
> +			run =3D pfn + MAX_ORDER_NR_PAGES;
> +		}
> +		released +=3D release_cma_pageblocks(run, end);
> +	}
> +	WRITE_ONCE(totalcma_pages, totalcma_pages - released);

[Severity: Low]
Can these runtime updates to totalcma_pages and zone->cma_pages trigger
KCSAN data-race warnings against lockless readers?

meminfo_proc_show() in fs/proc/meminfo.c and __show_mem() in mm/show_mem.c
read totalcma_pages without READ_ONCE(), and zone_cma_pages() in
include/linux/mmzone.h reads zone->cma_pages without READ_ONCE() when called
from zoneinfo_show_print() in mm/vmstat.c.  Converting those readers to
READ_ONCE() would match the WRITE_ONCE() updates here and in
release_cma_pageblocks().

[ ... ]

> +out_unlock:
> +	kexec_unlock();
> +	return err;
> +}

[Severity: Low]
This isn't a bug, but kho_disable() mixes scope-based guard(mutex) cleanup
with goto out_unlock unwinding.  Since out_unlock is only jumped to from the
kexec_image || liveupdate_enabled() check, calling kexec_unlock() and
returning -EBUSY directly would remove both err and the out_unlock label.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-kho-runtim=
e-disable-v3-0-8ea70b1b94a6@scylladb.com?part=3D2

