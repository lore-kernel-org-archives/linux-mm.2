Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 317E2606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 22:18:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wIm1gIbq
Received: by kanga.kvack.org (Postfix)
	id ABAA26B05B0; Wed,  9 Dec 2026 17:18:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A6BA96B05B1; Wed,  9 Dec 2026 17:18:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 981AC6B05B2; Wed,  9 Dec 2026 17:18:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 743836B05B0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 17:18:20 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id DC0CB1605A4
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 22:18:19 +0000 (UTC)
X-FDA: 85525859118.07.D92C054
Received: from mail-dl2-f7.google.com (mail-dl2-f7.google.com [74.125.229.135])
	by imf21.hostedemail.com (Postfix) with ESMTP id 1BDDF1C0003
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 22:18:17 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=wIm1gIbq;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf21.hostedemail.com: domain of dennylin0707@gmail.com designates 74.125.229.135 as permitted sender) smtp.mailfrom=dennylin0707@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796854698;
	b=PEs1rLRg2DcA59Tgju/8Xl3g12q6UpvTePuwARPzZvCJTt8bN5UvHpD+5xDpWqPzZA60D6
	Jero52FsGsFT0h6FG/R3QrcFZH0Aao0SJ9BToIUPit7Gk1OEzqS+H6paOgfhC2ti0U+dnA
	uclZyvi8dIdhDCOF89mXISAA2bjJRZI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796854698;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=WFqZL7WY6JShNWfSGlzZVfqc8t6eb8pVP3RsiD2p7/k=;
	b=7Att2qc9mUSTodaEhIlfcRZql6zm+rHZ17lo+q6DcsR+X2U/tDh5iSUmZwlcNraBygbQcC
	EZ0fyaTWWt3LHIoOdcsQ96+vJn0vQl+q8mg/STsMwYCWqOipiAtCLR+EeEXiqFiJBkuX5H
	9pnsrUCbZ6XgROqVdq87ASEVAjpUmos=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=wIm1gIbq;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf21.hostedemail.com: domain of dennylin0707@gmail.com designates 74.125.229.135 as permitted sender) smtp.mailfrom=dennylin0707@gmail.com
Received: by mail-dl2-f7.google.com with SMTP id a92af1059eb24-13985f8229aso1297691c88.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 14:18:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796854697; x=1797459497; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WFqZL7WY6JShNWfSGlzZVfqc8t6eb8pVP3RsiD2p7/k=;
        b=wIm1gIbqtBHS2NvTGrzVu502CzVZxpck3vfFkpiYD5HxYua9XOQZACFl/9jxC/LWqp
         xVYxhOpVUYpgfQOTqSjBISA3LcyEwJfp2p9SQzkzhdYkWcx4v3bwmLitqWiFfnw2PZxA
         +NnKrYBJDg+uKyRS2fNqLteIh4I7UFrA6tgxrUZyBsWwWsZQS/lDGqfxQhHoVpg+C/K3
         oLiLcSiOz6C+1b/Wc6zB8eLd/ovvLLojfsoXiLeA8+R3Dzygox3nKWkUmZTjifBvVg0d
         MU+mLEthoBbBMxw7iEYsyB0ILJjD2DhPQeNkz6cnMfQL4qZUj57dcho6GCKc/oShkTig
         0ZFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796854697; x=1797459497;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WFqZL7WY6JShNWfSGlzZVfqc8t6eb8pVP3RsiD2p7/k=;
        b=nyheSxR8VRozberJ2fbgfMvnNeVnpl+YCR0UGlz8GC2YDa32Zq6W+ONTmLExkEmk+a
         QkUWSr8GZEJSbTQHshS0SMeXzm7CdSGKgWBGKe5UVAZVGmBKnt33Ul010lFjzbSZocvL
         YA7f7xHvDWAgbd+wdv+3/tGLIM/oaQvRJo8UpGg9uJavxQOxlK+lOCX/ztG+GANz56TU
         I5zaMa4Ep0EVnQ3UQIqztJr3sVs53Hq6ey0/l9dAg/1EV92/2iPcCKBAZKHfEVWaP2Lg
         aN0dAjRkDYqryY2Om5HlJucGfyg9Vlk5AJsnXsJ/lnaEncSF/QXsC7J3pjQVQ7Sy+4G9
         JSdA==
X-Forwarded-Encrypted: i=1; AL+hErEmSmVgctfvZiIvP/xWS4bviUG5NBhl9LkdoymZQ9XN89Ai+04DgaA5CZlZYiDNST8Nje30UqHj3Q==@kvack.org
X-Gm-Message-State: APuU4Z/mwl2lZJTFbJm/Rq4/gPjVp2bb7Fo0a1XcboZLCXBDQd1ewNLQ
	FvoX5x0LV5FCTpwVr9pHJnM08LTLobI11kR5SgthB/t59zQN+vT2yqVH
X-Gm-Gg: AZFdTZd5pAcJ3mb1p0+fljl4am0+XCeO1F5wjE32WiXXzXZoJmImztwHo60uc9LdxN7
	T7RuD4Gk75Q6hKaVwkE4KzOsEust4yC88Sk5FHR/COD1UFeURSZoZUIStVvjFKMV46bKol8PNbx
	ASqtz3rrcA1mxeaWD97/onA3cxSlmy2K9TaMMvqGe12KE8Q6b/+pvvuk3BBj4x6PZO9H4KwJ11b
	jy0E1Pfryjq/op2uJT3DizgVyai9UR/48e/iFsTLIrCFLJjQtui9iA5maWEatbhD0EiqW4MVIBn
	XmtPiFPlsf8gc0ROu+05Pj8YYWJv4ct6pFgraHWZxVekIbDaKDz0FKFsKp2TFjoS0Cju6znpUKO
	J3SkIKA1r4dCq1msjZ8Vl6SSOsNE9j0+J2B/9q6KCKXBQ9YkvIZvaWa2IIsDNzrmFYBZ28iFjuO
	plkOnxn5VSKoVYmZFszj9oTKBKmkcNmG32wBu0T1YzM9PmOBxYXyfn4jFv5ZnUDk/4u2z79j0vj
	eYFeDxzY4ITenRKXqpIBIqpxYWx6LghjU/UggjZ1N6eD5EZwjYG/QA+arIMgIQsqeVpEVF6o3a7
	y8TIrYvu6kLn2aA7+sZd5PKPBFqud718OMx6qKdRmmBZQIOpkDkV4yMSSmIpGqwcKDOg0+xicGf
	y3/RcySZTpJ7GwHizUe3a8Tw6dI8JxXRNew3dD9Zc
X-Received: by 2002:a05:7023:e43:10b0:1b5:f8d2:d2bc with SMTP id a92af1059eb24-1b5fe871450mr3480830c88.12.1796854696618;
        Wed, 09 Dec 2026 14:18:16 -0800 (PST)
Received: from localhost.localdomain ([76.33.234.50])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe5a16ccsm12515588c88.2.2026.12.09.14.18.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:18:16 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: akpm@linux-foundation.org,
	david@kernel.org,
	gourry@gourry.net
Cc: ziy@nvidia.com,
	ying.huang@linux.alibaba.com,
	rakie.kim@sk.com,
	joshua.hahnjy@gmail.com,
	Liam.Howlett@oracle.com,
	willy@infradead.org,
	linux-mm@kvack.org,
	dennylin0707@gmail.com
Subject: [PATCH] mm/mempolicy: use the untagged address for the home node VMA walk
Date: Wed,  9 Dec 2026 22:17:23 +0000
Message-ID: <20261209221723.84723-1-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 1BDDF1C0003
X-Stat-Signature: r8z1wywkejct6typfawmemhp15kz7eyw
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796854697-759620
X-HE-Meta: U2FsdGVkX18POrTBVyBFkWFkFSn47Ut9+1TUkrQq8AU3+cULULApgXJ3LhzMJg7O5y+z8k+tjKLzsC9sybbLIAvOqbZtUhPls7qR7gz1c6RPwj35AzD/4po3Rwzi57qrWSd8m7GupX72ptP0aTxnIKhwiGI4hz9Qb2wPj19FKv7dMoBzNEj99RkhQjEPU5eU94P3KuWp1Ea3s1hvYRxvjTk2yug+YRTlkUV1ZJreLWmeVNmFf/E1w+8++jdiwou6GS5J9ykBvX97QU7vPNV9zr0vCaQdby7s4yLDrNupfuPPMeyHTkQEbvAHQvPLIuQnpuzzSBkqqbzBl9rEbF8TnX1/B6/W0NKV9FSrxi30qIlWmzvikGpa1X68BN1fE2Oud3ohne/9riHPLZaLfiklcm8zQfEIxbmkXF6x6SMfxURkN3z3WPoXKu4doAXz2sZfgaStaBqGkShoFtv7QwMnlOUPiYTTD8/NjDVPlpRYDV3O6MPj+zJfKxgxSBV6UXVjr1eR4HStyDoKLhD6omWqEq97B90LYc9yu8JX0W1z/V73dx5XNwf2xb8t/VJG0YpBIHXzzKJKzzE2ojkbhoYhGaN4A74vLavwUqiGjxSibygtn/xIMinpRJ472R4A6ZuP+LwppMDW6M0Fr+plFKfR97x/iz3D8qrgbNOB/qAQfWaoxVNmD3mgi45toFq4rGXYj9+vaT5lv+ya4rJEwH2/E7oSQMTER7rKn6cc5tMhD0QLI+7X84aYessuDrPC1a8pMevOQ5O1p7NXMk4fT8EN41u+88BDSX8eHDurnO2fCvlS5NAS1Ui2UVaAvXWKyHJ9JPZ0t72n1XXVsjruviscvpLwHHpKt5Lb/ly02U8PUILf3RCHDlT7k1In7HNUwomzMGv4yKC926gQrlrOrAkizqPeSKr8oEhJODuA4cYeTHIxWSVQddLz9cfrS++kn3TeaXnqwdZZAVc8aJDRyOe
 N8co73si
 uKSYjXgeJpPgNP5SBBH3nC55RhCtEpLyb9RI5GIjwe8Px/ki7+8DRARyHuKSC9BQ9BbSRcYFor3Ta9NMsBso1/4eilRPSI2f/KjSp5mTG2lvSNUlrN+Lsye11kdNWSuovcTEWwe/mUdPgFbakZJFlywNJucyCfXfplB6G8SJP1jFR2rjTX921UzBGFykD+x8nys65P246iqaV5wlqBI9118n3kS+6C2XukuNpHXF3b9p7tf3XVN9JdwpyctMfqf3FJIXcNdKnNzRCOxM6U/IKME3nnssoQJfOAnXZFa9Pt0X3nHIElaF2JVD3qmI3HP4xxkj0ckiK5hIHsu12vzORdM4WOd4lna1TOjafR/nWAMSx8tC/vQdBT9o55NvsJH3/CIU/UMnGtiqtT7b4900dEpUV8Ootj10d9UEVsrtCkd1GkTEPG1nnxqsBBdBTjjDrCNVtAzTNlB9e8h+LjwD0OUc0ThdFI29n8co0O3j9RXeegC/VR7oQPtLbSqjhGU9Y1BgfJc50F8rrR6/hCxRcjUoXkBms9thy/8iaIasRP0cHaZ7NuhNxqfG0VwvOdITaCPU/BAaokJue0dYxFdW3P9WxNFA1yEhxEKC25N058Fet3q3t3kBQfURRwrWu7uc3nVbDeN7RtFzW6LjsohdLN9LFu0cZHtEMEbw8a+oeZpVmvOJCoAoswqYpYxpaITHtikTuLsKOm6rmEoLBznof163iujYjJH/BJqoqcQOtmzxT3pglSqXrrzlSP3Wvf2jh/X85
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

set_mempolicy_home_node() sets up its VMA iterator with VMA_ITERATOR()
before start is passed through untagged_addr(). A valid tagged address
therefore starts the walk above every VMA, no VMA in the range is found,
and the call fails with -ENOENT, while mbind() accepts the same pointer
for the same range.

The tagged address ABI permits these pointers, and the alignment check
and the end of the range already use the untagged address. Initialize
the iterator with the untagged address under the mmap write lock, as
do_mbind() does.

Fixes: 66850be55e8e ("mm/mempolicy: use vma iterator & maple state instead of vma linked list")
Cc: stable@vger.kernel.org
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 mm/mempolicy.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/mm/mempolicy.c b/mm/mempolicy.c
index a247002148cd..5b6028a0a84b 100644
--- a/mm/mempolicy.c
+++ b/mm/mempolicy.c
@@ -1858,7 +1858,7 @@ SYSCALL_DEFINE4(set_mempolicy_home_node, unsigned long, start, unsigned long, le
 	struct mempolicy *new, *old;
 	unsigned long end;
 	int err = -ENOENT;
-	VMA_ITERATOR(vmi, mm, start);
+	struct vma_iterator vmi;
 
 	start = untagged_addr(start);
 	if (start & ~PAGE_MASK)
@@ -1884,6 +1884,7 @@ SYSCALL_DEFINE4(set_mempolicy_home_node, unsigned long, start, unsigned long, le
 	if (end == start)
 		return 0;
 	mmap_write_lock(mm);
+	vma_iter_init(&vmi, mm, start);
 	prev = vma_prev(&vmi);
 	for_each_vma_range(vmi, vma, end) {
 		/*

base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
-- 
2.43.0


