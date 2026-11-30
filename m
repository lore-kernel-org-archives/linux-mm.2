Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A13F4606A325
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 12:53:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jvDOz/O1
Received: by kanga.kvack.org (Postfix)
	id BCC896B05B4; Mon, 30 Nov 2026 07:53:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BA2EC6B05B5; Mon, 30 Nov 2026 07:53:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AB97D6B05B6; Mon, 30 Nov 2026 07:53:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 84F1D6B05B4
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 07:53:17 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id EB8F6409AF
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:53:16 +0000 (UTC)
X-FDA: 85491775992.25.E74C2DF
Received: from mail-pj2-f0.google.com (mail-pj2-f0.google.com [74.125.227.128])
	by imf17.hostedemail.com (Postfix) with ESMTP id 01E954000F
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:53:14 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="jvDOz/O1";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf17.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.128 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796043195;
	b=WqJ0Q2XnTxUjUy9CnoSC9KTxztsPHdHpSt91N8XPtYjTJCpMzM3yMg+od5JInprRGMUJT+
	rqGic5KK4qLaBvDjA7vxBJSERa5Kc14uFBxU7jedcTTqCAbXjrrsavl4wML5optLu5D7U1
	/pjYs+smHUnyzvpJw90dHXPkC4fLbdM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796043195;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=rTFqe3OM/HQmLjC5t9DeRVpqh4lqH/nSE+VddPxEjt0=;
	b=upEchsBKJLWNUnwzlnNmmf7RgsCmVu2OLahppPQ79oyORW8vZnTk9UvK4Y435Kmqf61133
	zQCqGOiCEjmS/tMY5L/pMqhU2NSuZK9VqyKlMuLyPsu95hzgdLdC/8oEHWwhjxW1exSdQg
	K0jp1gjdeG8VNIyD1Sf07TyimprjvFE=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="jvDOz/O1";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf17.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.128 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
Received: by mail-pj2-f0.google.com with SMTP id 98e67ed59e1d1-3b094d5f1b4so1797394a91.0
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 04:53:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796043194; x=1796647994; darn=kvack.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rTFqe3OM/HQmLjC5t9DeRVpqh4lqH/nSE+VddPxEjt0=;
        b=jvDOz/O1tkNPrC7wyw3b4FGjR7SQ632O6XRBcOtCONJ+uUxx6OR0dnsbR3+nIj9eWH
         shKhLHf25HyRvkAC8roYp1Rr/S9DrWT9+/pSPyuHvD/fnTSXhSgOPtmg5d5Uj9ZD9Mgy
         Rjbvi1spejzA0nX0AAvpByLWua91a1V2mREFrQmoHZNwLTeKd6BGBj0YjiGJRehdXssU
         AetPL3c2sBArDAleTNGJsWUwCeCtjumf9H+HxEqPf7abNRILYjhvLBJMFXAb4I0bkJRl
         QntkIN5iCoLRrKA7XpuIVUqRc/072hDkYch2CN4ja5+pgoXM8yezBHPmMpSPERHha05r
         MGgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043194; x=1796647994;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=rTFqe3OM/HQmLjC5t9DeRVpqh4lqH/nSE+VddPxEjt0=;
        b=lqDf5QfWx9Gqx5p1wt3QWOIfRzfsrWwHGpw30ebqwWZPLi4sO8lEVqBtnDb0XSRc2t
         +dZ+/jNN8SJ2KjWsi4WaQgGEdoUiIQisQeTbMbYPT5aA/8wZhUbTiTmF/ucqWa9FrvbK
         WSI8g04ySeTOlZI+SBIm2GgZunnmUjJa1ywTOvbIoUHxz+QNSV0q4CPdDkZ/pbSakm6a
         tOUXKRYD4ZJZSwmtbc931t1cQ62IaeL8oe0n6MHeDUdnf5CtWeXsz2bJZkWAITX/fK8G
         VbolBI2vrO4dGP4w4lIURY/EIvFeDrn3CN3/KkLVWkkcgzrHqlg/ucW+yNeFPaNhZyK7
         B6kQ==
X-Forwarded-Encrypted: i=1; AL+hErGkw5/F608XdFam9Eo7CYVz2LHyKfcq5qtpc2DAuz/zm4vdR83a68ly3GykMaptZ2ZfELfhKHoQmQ==@kvack.org
X-Gm-Message-State: APuU4Z/C+oWsMSz3WErSZto720a3lnHW/khdpfXrAvVq+OghNQxFDvQV
	FwMmmiVCGcDf2lF7RbGnrT8EzIzdpjihfmvrPkcXUemcBTMD5x55AVMA
X-Gm-Gg: AZFdTZfI77WSxfF1iBfIkhQclk6pDrUbhcImNB/X4qKixfap16ludB6+t02zmF1UkUH
	2yQxCF8XzMW3FiVcgqTSORqF87mlCXoBzGME4EwXOVvcZNzm9vFBdvpI8tCx5RzhHUZUAVujDIA
	c4mah1Fsgx+EiRssfbRVBGeWn4KdykfZ5Bzo8QMKMidUu05eqZcBXnZ77dqCaxRrrJeHT6NPyQC
	Dsb7d87pxijFXjKLpKxI/+EWPngQG/QklQ1oM1nlBapROpv52hz+nFWuskyVP8RxMq5GhVgFSRg
	OOKtGuFgtUVC0yRCBcVClyOqipLofHoyibBhxsIkRxXoJHG06nQsYIynH7ajEyZHXKtX6S+Plr4
	a3QT4aUDu5Jq7G800jB6In5dp4wPIAzJyaaNZ/IE5sOUXT9axppIvqN2Sr4R9+eWFboowwlTS9S
	JAPcs8Pd0BLMPPAb9KO0vkJaoVM13XJczRa3TXVuw2ibAIL0hjDMJWrcvvslT7udTUSvihK+u4x
	7TUus18rmZlg/QkgmCFpg9sE3HNuvdfg9FDl9qKEDA0SfATQ0pY8kLcYsf08VJynVq48owKm7dU
	8RixUnxOgM5SvIkpNoziDVo5AEr4SDGIoxD7wbRZrF+SnhSKav8wX8MNubzZDupCUTfm6Xzqq1k
	34dM2kkHR4RBQvoSFDPAOAkY6thWINvd1KqAiaybgWVe+Yy1m3sE2d1kqq1TJLfn329lIEoK9OL
	cM1s0801I5
X-Received: by 2002:a17:90a:d2cf:b0:3aa:f2c4:12e9 with SMTP id 98e67ed59e1d1-3b41c7c22b4mr30168811a91.3.1796043193507;
        Mon, 30 Nov 2026 04:53:13 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b7d36bcsm23525863a91.3.2026.11.30.04.53.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:53:13 -0800 (PST)
From: Aveline Noir <jm5905938@gmail.com>
Date: Mon, 30 Nov 2026 23:25:42 +1100
Subject: [PATCH RFC] mm/damon/core: preserve region age differences during
 merging
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-damon-preserve-region-age-v1-1-8701093ad356@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQrCMBBFr1Jm7WDTiqhbwQO4FReTdNJGMJFJL
 YXSuzupy/957y2QWQJnuFQLCE8hhxR1mF0FbqDYM4ZONzR1czSmrbGjd4r4EVZxYhTu1UBS0Nk
 zGToY608tqK+MD/PWfsD9doXn/8xf+2I3lmrBLGVGKxTdUK6tv/dJMPI8wrr+AMjq5LGjAAAA
X-Change-ID: 20261130-damon-preserve-region-age-cb9a1a41bf83
To: SJ Park <sj@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: damon@lists.linux.dev, linux-mm@kvack.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Rspamd-Server: rspam02
X-Rspamd-Queue-Id: 01E954000F
X-Rspam-User:
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: edhms8kz1qupik33f9ux59muw4cb9p4x
X-HE-Tag: 1796043194-994310
X-HE-Meta: U2FsdGVkX1+QQYgQkfUQzTvpMYw/e+E+E89MlbXGKsNHLU2OY0wMsoZ7jwLTtBt80d31/NRbXtrg3cJQPVWNbrGq0IYVds+A72x3Bq72MlqzH4XysPZxc9MY4SyVqj4iva55FTUilVZqJJJ4icsXCTXkdv5c9VkJ4MEqVgnVxiGFuqU8SGCm170OwvZPtyy9kfzemY+/IrxHVeTXcRcg8ax1FeBvIXEQGpKNEDvX4+oaRPdvifb2ALjKqY2SO5uWBqQ1wWH1WuRTjwH6ZrzZzrBn3+Dz5LzJDlHhhFfyejHN7ZK5kQ9ShSqC0pA363+0IbUYVYhE6DF8KLJobDqwbHgeRmAvPwciaGOREmZXQpip1R6BqTw5sM3+gnq1ye4Tv73/3xL+Hi3PB04gRnwlb8rKVZcXdTbDND1q3GtY5I6v33kGeoMk61Cuw9eVTHmTtIF9+n3cZQM+3WPGAymL4tclV3havb5IiNjBTQowGHNmkQRj4Vvh+bA+NLXwPkPOWrO7M76zu0jaTFiUvdTW8ILfgG0IgWVso9lhgUG2Q0AVaM5PEcEMsDypUSKbgvuIfYnIQUKUtAxGRk9tSYzNr0NlltaXp4UrIixSYYKEjwcNeTcVkYxsYfckdKh0w4WpH5tA+D9YgG4xWEnr3ifSHb7t3OCSMEZW0H4VLl/Z+4dHb6PqTviCG6IiGFRP+54/Fve4eKxuYfGiNVEgKJL7HeLwQSdPD0SOrN5g+sxSWBBuKBJk+AE+cmwosuFj3zfMH8A/s7h0/cFYUeBpsGQ1toOefrccWy8WDhVZmfPrhDYRjDehNPNOCXS5MsCaP2QWZO7j8muXINaszPzFaKA6QgmNb33WDJ3/jFmpuc0AF4cTEtOTAjF+n4pkVgVlATwegp60jGzfLG1vNapmDLkRxj2EnEL/2c/pfNAdu7iRnE/3sQ5cOpFpigVDQLKWSUBEBEU/o1YQt42+hcJ5St0
 eUHfBwSL
 JuckeRXw+nqvpvOxxc+OmP9uJ5t9Qa2/Bb96taE1aD0tSLtazhnjBYycas958jGF6GrMQVoNpdhdilz5KJjip3LngnmVen89j12Dg167kOiBMe65uKWHx0joY2232ToZkcVPd3HXunxw05NGe/7h0xXV1hYvgMzJxJRperFdAafEDTUXDd0JJ3DG5IPNEAyn19yps8vcBjFq+i9JHqw5kP6y+RJvGSMWq04MJfv8olPwcczCP1To9EKudbaI9lW+UVk4m2ToPy670FvBTkVfjsnbzaBWNUZiGJrTMmhEPNDHFWAnQKIo41GnUNgrFJIcq1Za5uO85lHQy6Qt+etHhsxdOuK6jhjn4e+eadxEslM82tTHkPc9nEXnyvpah2EgtrnSXS3zuwcVHrM/LTI6GkpE3l5o6so5eKJ+OjYjJpqimCWWpTpUtAJNFdNiKYJkMP97e6tub5L+tLMOuFiDoT3VobPcqnx6pu1awMtAvMu7EnjQyYZ4D6k9I09kJAoZPP+nwaPjNgJ2cDTzoFs40tYHby18IdxvtQ7uhocwkFqoforAajAstWPzbsZg8P0LrGmcXU52fIPoJrRYvpkKGXRguEyWU4XqIEUYNkf7a8IfiZehYqPVeYn3U8kaGaobs2sGPaeLZD5vQJT53LRlVQLkH1fNplNYQwjFeWiSPZrFiSUGYftYJwPILvQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DAMOS can split a region to fit the remaining quota and reset the age of
the part it acts on. If the two parts still have similar access
frequencies, a merge can bring the size-weighted age below the scheme's
minimum age and delay work on the untouched part.

On the first merge pass, keep adjacent regions separate if either has no
accesses and their ages differ by more than both ten aggregation
intervals and the younger region's age. Leave the retry passes free to
merge them when the region count exceeds the configured limit.

Signed-off-by: Aveline Noir <jm5905938@gmail.com>
---
Hi all,

I'm not sure how this change would behave in production. I ran an
eight-range SQLite workload for 900 seconds per run with PADDR, a
120-second minimum age, and THP=never. Started with the default limit of
1000 regions. In three exploratory pairs with tracing enabled, the patch
saved 164 to 203 MiB, but SELECT throughput fell by 3.60% to 4.04%.
Including reclaim and tracing, kdamond used 32.88 to 42.54 ms more CPU
per monitoring second. Swap-ins increased by roughly 65,000 to 96,000
pages.

So I then tried lower limits. In this case, 300 regions looks like a
reasonable trade-off. In six fresh pairs with tracing disabled, the
median memory saving was 84.45 MiB (76.89 to 97.12 MiB). Median SELECT
throughput loss was 0.72% (0.28% to 1.03%). The median increase in
kdamond CPU time, including reclaim, was 10.64 ms per monitoring second
(8.18 to 11.94 ms/s). Swap-ins increased by a median of about 35,800
pages.

Those measurements used the same merge rule on a v7.4-rc2-based kernel.
All 56 DAMON KUnit tests passed with this patch on damon/for-next in
x86-64 QEMU. I may also experiment with different age difference
thresholds later.

I'd be interested to hear from you guys :)

GPT-6 Astra helped through these tests.
---
 mm/damon/core.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index b791a2621bd6..70545b3e16ff 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -3745,6 +3745,11 @@ static void damon_merge_regions_of(struct damon_target *t, unsigned int thres,
 			goto set_prev_continue;
 		if (damon_sz_region(prev) + damon_sz_region(r) > sz_limit)
 			goto set_prev_continue;
+		/* Preserve age differences for DAMOS on the first pass. */
+		if (count_age && (!r->nr_accesses || !prev->nr_accesses) &&
+		    abs_diff(prev->age, r->age) >
+		    max(10U, min(prev->age, r->age)))
+			goto set_prev_continue;
 		damon_merge_two_regions(ctx, t, prev, r);
 		continue;
 set_prev_continue:

---
base-commit: cb30f5a374c534a3d12879d85f73599489172eb6
change-id: 20261130-damon-preserve-region-age-cb9a1a41bf83


