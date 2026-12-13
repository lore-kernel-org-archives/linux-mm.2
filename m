Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D57D0606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 17:07:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IPfrvI1V
Received: by kanga.kvack.org (Postfix)
	id D7BB46B00EF; Sun, 13 Dec 2026 12:07:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D2CDB6B05B1; Sun, 13 Dec 2026 12:07:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BF3D76B05B2; Sun, 13 Dec 2026 12:07:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 93EFB6B00EF
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 12:07:39 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 07AF91C46A5
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 17:07:39 +0000 (UTC)
X-FDA: 85539591438.13.55F7C88
Received: from mail-pj2-f2.google.com (mail-pj2-f2.google.com [74.125.227.130])
	by imf19.hostedemail.com (Postfix) with ESMTP id 2D7C81A001A
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 17:07:37 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=IPfrvI1V;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf19.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.130 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797181657;
	b=yjC1GthELQxHVQ0rFFKti/JpYChrUcPyULu522NhQSDz/m90Kjx0Bqukjte9/0AB7xIVfk
	ttK8K52/2m5RhKaD4Ed8mwuYFGwA3Eiblxm5/pVApk1ia8bKv4ZZIN60JVAjWGRqL/NLXV
	YWwQ4Zhg8y6EZfIGIzU5X6fte32S6lU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797181657;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=XgoWT1z5V1nIGuEyJutQza+2rAqr3tmTWHErV28iMvg=;
	b=Y/+X08nw9BvBb9f/TWpZ4HgzC4Okm1fW4JYyUeWS0W/U7OhAg24cZe7f/SfuzRaG/KfF9N
	YWQ/32yp+o9i4PgLXTOLmnGF7aM/pnJoJiTVXKwVjnLfw3uvlg1SoHdkaEW3zHiCQjiuHf
	rcUwj5GmWVmQl9b5I3xIpNJG0bExlD4=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=IPfrvI1V;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf19.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.130 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
Received: by mail-pj2-f2.google.com with SMTP id 98e67ed59e1d1-3b8af9b3a7eso1215005a91.0
        for <linux-mm@kvack.org>; Sun, 13 Dec 2026 09:07:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797181656; x=1797786456; darn=kvack.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=XgoWT1z5V1nIGuEyJutQza+2rAqr3tmTWHErV28iMvg=;
        b=IPfrvI1VA7cf9i2xHI8beBC08T5yowuqnR3+uOpf1eWZrl1BX8geVR9dGqeI9cbwQj
         MHzQXTfbP5VW3kPNfEn3SgEzTF1wx1+zTAeD4afV2xAJWhFlIBeoN1r7b053dzBjzFIZ
         tpZWpqTycZtCMwPgqFahmJvM4zlwFIYJG43TlwTFJd9WCCL8im3sb3sR0kFBOPijm4/V
         1qsi/x0KGAAeHZQNpffAgMMHj7qwBGIFBDYjDtigfXGVtR+O+3OVKgJzEoN+3oR3ILyv
         eltazYE6hu2GmnfixGyKf9YDbyQ12pVREjiMmDKN1rNvwbe9/tREJRZclkmQYiDeJ6ql
         RJPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797181656; x=1797786456;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=XgoWT1z5V1nIGuEyJutQza+2rAqr3tmTWHErV28iMvg=;
        b=eVRLWsDZmYuvKxzGvOz8mpnd8UYjwCzkqVzIZjbXS23157EdBhQXMjzRc/LT/iqjuf
         H8kWq36c89+2WK3q8NbkeaElIZgb397sEBpfyDgUSr+ME79ragc2JJraxJpWEnYzobfN
         Q9KXj+VO/xcGCNCIB/uU9UaaMC+cf9CySduQg5ohLUoBUYT/r0JIL1RISvoPN0eovcMV
         paS2x/NXlFd74d0OOk440BOEEszZetMhND6U+6I17ASRKPLMgnF2Yd6kuoyw/Tg5FufK
         wXn3rMgtqnrwmkOVl4zPVFY8a0OkxaReBXy2x3eu1IDflBcRVKKEHudbJdp4hyEeXdfd
         rsww==
X-Forwarded-Encrypted: i=1; AL+hErHTZntqixD2xqBtQeRMSAjjb1hzudC9/YxZkUL1bW1Yq7AL5OFjEJH4qeoyqlE2EL35Z7mBsCF3kQ==@kvack.org
X-Gm-Message-State: AB4q+uGSRrU7f7TZjmGWRn+M0gSO7TDQWIjyyqfkfZvnWv+1LyXQUl53
	2fFQzSlMXylRS2Yk8BcTOIz6vyqpD/LwIJSlWBiuvGaWpVPCApXjox9x
X-Gm-Gg: AZFdTZdvSXbx77sIpyKObF59bSbiMzC5+6Fko+CHgZuDs11DciK0em+HDD/S/4V6T8o
	4/ZLIQI9bCEalEI229236KhjniFNOhZPzKMKy75vRgEEMu87IP8VxTAjsiQzht1w5J/Bdf+gx9p
	P2jGOh4OxYFb8J8NdzGQArgnbJq7GEiFObX9M78lSffbPTyGCKZrA3WERuVNwagqkL1qWEwgr4P
	NWxfqyygGBLshdVIpYRQzo+XEfTk1qcwXGYUBqljHvtyFaRo/o8ATyRN0+IFB1TUc70z+gHBVj4
	k607yhN+C3iwZCyx6nBP1ugWRovW7JiT6mZZgoF4WcbF28uzCj5kDb89pOYv8jUKK//09fVlp2w
	h55BREkhrRf7IiAzW13nkJQXjJZsf6m4U9Ab6Z8PB9rqcyJhTRLDgIuFEdGGeswdC8/3soZl6yU
	H447RuNdJHQV5ZOpQoSFcO7SRxyCnT//qo1k5AefsPefi14vF9Y8ebcXwtfwieR0HmrV4/ilkhQ
	OkRdUIgMW/+nG/J4Np6xghJcnfJ0TmU2gAFgU6NUhNIxdc2HMq8mi4f88I3NLNzBtQn8Jlu6p69
	U5tjgPVq3MbOPFVdVh7+z3GWbfEKTFNEXH2WlLgepBcIKk9wVvcCVCio0XYe0C35W3ILFauIabr
	PrhRXwZLrYACjoqoQ3tOx1Lu2vwmq5JqUiB08PmjaA1XR1myEjGD4fVAnCvFKFoI=
X-Received: by 2002:a17:90a:c884:b0:3b8:adaf:db13 with SMTP id 98e67ed59e1d1-3b8e9ff3ec2mr2566709a91.30.1797181655848;
        Sun, 13 Dec 2026 09:07:35 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf5542b7sm12721784a91.17.2026.12.13.09.07.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 09:07:35 -0800 (PST)
From: Aveline Noir <jm5905938@gmail.com>
Subject: [PATCH v3 0/2] mm/hugetlb: fix subpool accounting of unbacked
 charges
Date: Mon, 14 Dec 2026 04:05:18 +1100
Message-Id: <20261214-mm-hugetlb-subpool-pending-v3-0-a44500af0852@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/12Myw7CIBBFf6WZtRMtKo3+SuOCxxQw5RFojUnTf
 xd05/LcnHs2KJQdFbh3G2R6ueJiqHA+dKCsCIbQ6crAToz3rL+g92hXQ8sssawyxThjoqBdMDj
 oiQ/6qvlNSKiBlGly7298fPy4Xp6kllZshhSFUGYRlG2T98f/djNg3z+Qxe2EqAAAAA==
X-Change-ID: 20261214-mm-hugetlb-subpool-pending-7df67d5d69ab
To: Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Usama Arif <usama.arif@linux.dev>, 
 Karl Mehltretter <kmehltretter@gmail.com>, 
 Ackerley Tng <ackerleytng@google.com>, Zhao Li <enderaoelyther@gmail.com>, 
 Jinmeng Zhou <zhoujinmeng@bytedance.com>, 
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, 
 Wupeng Ma <mawupeng1@huawei.com>, Lance Yang <lance.yang@linux.dev>, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 Sashiko <sashiko-bot@kernel.org>, sashiko-reviews@lists.linux.dev
X-Mailer: b4 0.16.0
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 2D7C81A001A
X-Stat-Signature: ybyyto1sno1ycjynjabmn4gddm8k9swc
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797181657-150827
X-HE-Meta: U2FsdGVkX1/WprzFNVubGYE9iIACWzNwn8wW8ybgFiVBTVk4AAm/HUuVog3KjGmvhpTYnzV4CVIZhBtT7N9X2jIAEzpfhiarD7jolK9LNYiyk9Pk9slMBsdoUi5ajs1kYXZiZXa4Sq2Ek6v2Lq02TZ1UVQpW+/qbRpWEFdu98w6j3LHXzuKQRQzju/va13kVBvrDEzOj5tRcWgRKkc+mklcUtFfEVNzycMm0n2nBSPaJ7Q2ihwFyDT4EdEsro2KDYmYD2C+bpj/pnz80zHbE1xXnzWaevBY55U2VJOatekaCb9yG12uI2k++Hz59t0Djg+zemZ5Z0HZ0xvMLeXbJwABhzTIl6+8k8jRwtEOB5DsFkLW9Lp9WztMXbLSCdJktpb83hiz/Ex0O/B9h6yWSPWqpSKFyqLtis1iYyTAkGQkoNoxICVTKamtK49GSudphBG63+gVHPTwMam7Wu+QcJDBHzRuZo1htQYqaZYmZPUeWo+aqwZksgrByKkh9gXQBhIPtuM7HXRs2bjHwqF//b8R2UXGbEkZKGymms0jrjm1ngEM3t4zbmauqSiEnFIvmIlWgrWVJv4QFdj13ELDBXVSWec7SIjx/KetI80X+glZXuS5358R7GBFG6pnpg7e+V2HUR7k/w7/r1PHlRdi/6PbJEsGFj1OuUCW+Q22iza/c+Za0png+pLkpmwmvo1D/tRXfbCLW+jSHtc72+sBlnkQH9irL6aKgEdZJm8N4tkVfMDxxTyXkySTg556JJRs02ik6nvM2IZcI9NvsOTmtwdzLFJydZlTjjrUhSDkUFDGwgbZMFyp/atELf8hVapbPjXjxcZ6l0QZ0YyZFz3F/KkiPHzy/pXtUMpUZWVrf3e+NDBEd9WMvuKuV6KX6b7vj4JQL54Q3bys4N5ZifVhRTlepCI3YfqS1q8aLYD/hyt3t2DUoklcVybVDJC3lLkJRJ+qOzAzhe/E0npCMuZj
 KOwWn8xm
 swZ0/uDYgYqe9qtr1YzPSCVR3Ur9sUQINdVfG1K5RaQwi6eLiIPCowrcjuBIeStOWZYyftwGSj6ZV8CRG9zBS8qcrZ8RYm5OdYVNOxMc/5t81a89p5M2daVwsCt4MPzxLVkUXdYWCkfXQxRxcXHZP53UbMMBJ4fF1zi6c/3vIV3THLAnw5w8ieCnjEnuQHJ8MgbYyTXE5CWeS5cn/fb//p/CWkvkXl1wWQ6DSB8gztJj/BN9hi+0jVOwGvhBBw3zyuy/l4UBOfvewvygsp6yHqIAYUJ08BLmmcU2yaI3EMKdfAqT3wuVNEW0nI03YnOa6HXtlkw779+W05O4c7MCfGSR6vf2jKJJIFNTy+PX0Fb6/wiFZRRUXfMgOSpjCK0ocgL9Z6gefe7BStEtOWY/Wu6+zIGM0CzQEacHnoDu/vnJvlkwOBDKgSqajEsULeROvVBPGb8TFOw/arZEQSmL762XQtWJE3TOXt8lluQIK/LF0Xkr3fEMiveNC7OO+eVoZSgHDEPvGGkV3whShC/OWZbYgFc8jw6TMZyp/fI8KED6d09NMmQt5DvQCX/Zv4LO1PwwSITraFixoImxWvEsXD2io5vLIn6jLx7DJMuxk7O1g1dk5LHgMExsIjaI/Esi8aluKsrrQwqyljLOOryI8014j7BxE6VWYCrYMF2OMwGynZjeZW7cN0yfHp7T8wywgxx4IqkqRjQtTmR/JsWkOUOYsg3FSuz0NtrJugsnP34yHj8PHInlBMTkaisQ6nuMiz44vlhZJLnfwGwypCTEvAloO9lCeGlQUhAuh
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Andrew, Muchun, Oscar,

On hugetlbfs mounts with size=, hugepage_subpool_get_pages() charges the
subpool before the caller has global backing. Patch 1 keeps that charge
out of the min_size= accounting until backing is obtained, so a failed
reservation that overlaps a release on the same mount no longer leaves
the subpool short of its minimum. Patch 2 drops the charge when
alloc_hugetlb_folio() fails instead of leaking it.

v3 adds patch 2 for the pre-existing alloc_hugetlb_folio() failure leak
that Sashiko pointed out on v2 [1]. With patch 1 alone, a mount with
min_size= keeps its minimum while mounted, but the leaked charge still
prevents the subpool from being freed at unmount, so the minimum stays
in HugePages_Rsvd. Patch 1 has the same code as v2 and now carries
Jose's Reviewed-by.

This series depends on 92328f692775 ("mm/hugetlb: serialize subpool
release with folio reserve restoration") in the mm tree, so please don't
backport it to stable without that commit.

Tests passed in x86_64 QEMU with KASAN, PROVE_LOCKING, DEBUG_VM and
DEBUG_ATOMIC_SLEEP.

[1] https://lore.kernel.org/linux-mm/sashiko-outbox-266563@kernel.org/

v2:
https://lore.kernel.org/linux-mm/20261212-hugetlb-subpool-pending-v2-1-1be9842c3842@gmail.com/

Thanks,
Aveline Noir

---
Aveline Noir (2):
      mm/hugetlb: exclude pending charges from the subpool minimum
      mm/hugetlb: fix subpool usage leak on alloc_hugetlb_folio() failure

 fs/hugetlbfs/inode.c    |  3 +-
 include/linux/hugetlb.h |  1 +
 mm/hugetlb.c            | 92 ++++++++++++++++++++++++++++++++++++++++++-------
 3 files changed, 83 insertions(+), 13 deletions(-)

base-commit: 596355856fa1c93be4a1f962f1a51e8de3b2f4be
change-id: 20261214-mm-hugetlb-subpool-pending-7df67d5d69ab


