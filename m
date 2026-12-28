Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EE41A606A31F
	for <linux-mm@archiver.kernel.org>; Mon, 28 Dec 2026 15:57:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y9emstcG
Received: by kanga.kvack.org (Postfix)
	id E1B946B00EF; Mon, 28 Dec 2026 10:57:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DF2E06B05B0; Mon, 28 Dec 2026 10:57:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CE1656B05B2; Mon, 28 Dec 2026 10:57:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id A47E56B00EF
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 10:57:07 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 37034A055D
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 15:57:07 +0000 (UTC)
X-FDA: 85593845694.07.FE580C2
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	by imf21.hostedemail.com (Postfix) with ESMTP id 5EE281C0013
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 15:57:05 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Y9emstcG;
	spf=pass (imf21.hostedemail.com: domain of b.suvonov2022@gmail.com designates 74.125.227.135 as permitted sender) smtp.mailfrom=b.suvonov2022@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798473425;
	b=duSGdSxgRjvEUPYvomw4p1Fbc8dwuwYRA2WFTHAZiTqvnjvvIfI0YJR0lgONHx0pIqHK8e
	M5J4sLR5xS2SVJZLIV1MbWaQa2Int1z4cJvCUn05i5IxkmoeEpb5tN6qMwtISqe8VA5BsT
	j4LQzzNRQAVbvKlqN1CJE/DOeRCdtZg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798473425;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=M5TWx0bMWk/7+7Y3YOO/Ijucq2UMsrgKnEE56xGtL24=;
	b=GdcjBoGKPpUqki1HsNzsXfyYHMwD2Zhgal27dPGJ5VANTJ21LzfkvKajm3xsztxUiq5p7t
	0adCbv4TqEYaQxZgchiDGbO7qqv9M9j0DgeRSFHKSodDBJO+0+Ppr2UypdL6AfDS7C5yTg
	1u414uWbeZRbp5HxrisOWRmJnAHOkVc=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Y9emstcG;
	spf=pass (imf21.hostedemail.com: domain of b.suvonov2022@gmail.com designates 74.125.227.135 as permitted sender) smtp.mailfrom=b.suvonov2022@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pj2-f7.google.com with SMTP id 98e67ed59e1d1-3bc1dd7bf43so591827a91.0
        for <linux-mm@kvack.org>; Mon, 28 Dec 2026 07:57:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798473424; x=1799078224; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M5TWx0bMWk/7+7Y3YOO/Ijucq2UMsrgKnEE56xGtL24=;
        b=Y9emstcGNmApSyufaTvao01PYM3mqJffFarb0uu/J9d6AkaAffGxpf/8OwxV6PGG49
         gWHGeS30Fc5uAvcw51+VkcAE7pKH48O4R3RJ43HMI3T5ZR7FJ3TopL6gO4fNxElbOUkF
         AwGaxgKaIse1mgzIzNt3Sc1qzzuXwE4C6EP+WtGupg55AlYQtcekXHNVgy0dqSd8a4gs
         5N/ovGcWmG7OcDJ8nfJGkvWicWQLzA7bAUD4VkhPwqsi5cASV53jQa4FV44as52k5gN7
         hzPWCfp6AsKlfrK2TH5tMprmM9J4ymldD5tQI4bWe7pLr1o7VuEunLrbCnE2ZfpP4VpA
         j6zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798473424; x=1799078224;
        h=content-transfer-encoding:content-type:mime-version:reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M5TWx0bMWk/7+7Y3YOO/Ijucq2UMsrgKnEE56xGtL24=;
        b=utJXO/39lp+kX18uf5Mj5mmRxcwznh5Ol5vBsWok4U9MUkVAHVtzbB58McW2j+jAcB
         WcHP8N/6JPIhYA4Mk/W/PKYdhLsdL38S18Qc6WpEXJZjQG7mmeyzCBkwZKYM1BTQ+c7Y
         u8PaiRI2CSq7z2gA0ngXmSByNK3mXzCP1xlNCsga+wIiLMwMNYwhUn1jP9OQE5g733E4
         HVeDdLeBszXPahieYk5qxcmdwzwsQ7TVfE19gsBNE66ASUVRADlNeUZepE9WLl0LvZvB
         UnP0iJEw4+1+z0KDcszj+CCokPmuVvcXVgVNQlvq9PIjB5F6qqz34Yx02+kBztO3OpCr
         4BpA==
X-Gm-Message-State: AB4q+uHARnHNlUCPOOswcbk7h0QB18PuHPxe6p8wFHMLVTMyLC+Rr9EF
	2DqUih12Lp863MHrWZLUF5U1qpMbE73DTX70rEQr+nHZpz5Uom0Lq864
X-Gm-Gg: AZFdTZd1tZsfeNsgwdCE99I/XYwPj2QZooYPup0GLUvO/YpYmOc3dEoA8OkqogPrTye
	vsE4tF2kXko1kvtsxC0VQPz+vOsfpj2TiTE4MZYBcbBg7U4SESVCdFVCXs0/EGuidBXvW1XGxCK
	QU4rRm/y+WCX6z98h6SZX5m1AHOn2ytcTm4nv2fwFf16zt4CB27/kAQ+xv0koMnFVWQ/h6YVrJY
	xZkhY3ZaaKv+pIXCmA5LRz3oI6U/PB+CeWlCBO2wj6pfGygVsx+DKdmLD1KP8xjhpp60rKGxEzi
	2Qr6logLwFVt9WgVWRzrlplVEXClyWEfVS5BAq+fYMw0GgClLkpHo0XqtHVZ4ewmqdvwcbInWqN
	hl5q+pSTOF2+eCqFeXhW4XFr0wzZ1jvTgue2ve+uBoVHWxYGz/cB6Aol2sjNK+JzSa8BkLV7p4Q
	pqhBU+5xRrOgpRObGHpLYO4gpBRpFQ4lourMejQusKvd9xRjuc+vsxRFhdjYVJGujEkK40WGgh1
	o1RZAIWPmeloD4opl3AFZDozoB8GAaREABSENr1kdbpUkcDy34NgLmiLKnz9VJwlyqmUZPeK9kc
	X4FapyYhpyDMwWTJM5s4ZD6cG1ASHWilOy+SN67HmsM6d+JWsgR1IDjgwYGHryxDHH1WqSuFMjx
	iCQ00g+PK0A==
X-Received: by 2002:a17:90b:35cc:b0:3b9:7d93:16b9 with SMTP id 98e67ed59e1d1-3bbbb49a178mr15902852a91.45.1798473423755;
        Mon, 28 Dec 2026 07:57:03 -0800 (PST)
Received: from epyc-7t83.ipads-lab.se.sjtu.edu.cn ([202.120.40.82])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb75416c47sm44048776a91.13.2026.12.28.07.57.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 07:57:03 -0800 (PST)
From: Bunyod Suvonov <b.suvonov2022@gmail.com>
To: willy@infradead.org,
	jack@suse.cz,
	akpm@linux-foundation.org
Cc: linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org
Subject: [PATCH] mm/filemap: skip already mapped pages during fault-around
Date: Mon, 28 Dec 2026 23:55:13 +0800
Message-Id: <20261228155513.2711622-1-b.suvonov2022@gmail.com>
X-Mailer: git-send-email 2.25.1
Reply-To: b.suvonov@sjtu.edu.cn
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 5EE281C0013
X-Rspamd-Server: rspam03
X-Stat-Signature: en79ek4ttg6nwju3m9a63kyocmid3eea
X-Spam-Status: No, score=-20.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798473425-615098
X-HE-Meta: U2FsdGVkX1/tx52Hr2nGrk5VxmRBVkbZTxzcni6GQDT/fjL3MZ6m0lUVL1p/lqCXHq9uKCrh9Hj4czdXcMZIkL7xt+qIThcYRhlO78T94t+nARZPtZiJ7Zesw9F1isMtvi0YnqXOfRrPwnhn8NGZjeZwSZhARESGejXAgzfOXPDMjN0cl1isfegbzGTbYqTuNkHO7+qfLNj2zBLdXZFp4Ewb8niGz3EyGy+Pj7/qIPei1foFejsUR/y107pVI+Druwl0aHXi8PgPTx9yx9JWXxuYlnAuKX7reGkS+dOxW7U2KiUyaHM3BHUdDCb3YBrmpOTlgMg9IJ9TtkoiJ+jgG83UUWHJZaxc8OaABLD32rwZc+CZ82dOFDaNI/ANI+tm/DHW1TGMwiam+vZQ9KFPpq+ataKt/VXqWXHeJ0WnnjBZUJtX5wPUKR31Kgqzsvv9YnQbhZZieiKVLHyFWRmnzgICSpfk9h+qirLrV9zpRbkiyzkMJoZjUE6DRt8p/jIml9hqQjozMSak1E3MyjmB64H12VanKy+H1M/dWsUxBlnG/M4PhXdrdi+UxXza1dXfRUwcW1DX1HLXoFGFGwKrKVeG5N6APMGVRvxRY3UFSQ3P36sjAFJQxHc9SLLgX8rtKDTOkMc13rSRP9/khTOa8pgn0H4CPbDMdv9BkIojDiSZp5Cb9wYZ2AWc+yjnYZXGaDj6/ccuYNt31fK8W7QPO63NeNdSrbvjxyR8c5JP1XDYDUR7ybWihdC5DPCnf5wI4ONrM884U3Bo1MgG/sO5rBn05N9zrv+6zAOfHJv7xTu5lF3tiHNo+zccaxghuW14Un2zfQTs84oZyADURTKtwcA/ZyRWLVHmYda/KYG5rduZeJX6o9FjRbf7La6NyL5XVbwk1D9M0aMWnAOrvjkDsW2TFT++Z9iSVbyekYsgd6527jcmbHBybPRB8vKb27EjqjSuWXRRt0AAQM26PFL
 zg6fA/pu
 pqyddA2xROf4XwWgAMQMTAWFihoFtZHIsrMuPxRZEWJa7na0ViobFvNp8aPwKDEZaNg5hetMST87KazWgBxMRsm+29szDGxnz6Zs0HYgN6+rNjhhGdNscjSZdMGAfFSm7QxjVgXzkvT/eORtlyHSXAMerVIeANFgK3tXfn6B+WL/PvN7k0yc1+FXiU7sDLOfSQZYmNExWiQrhSEL+l3k0Fqbpwt3CslUqs+58ey/xw/VFnbfPNd752mpLRaTV/9eqKPE7ehqPcvWjjpvHmSK7oNmpKtR/5+zkTfHu3IPBI1md+CF9DkGX1g8volmcKX0gZH/nZHpe5/0zFD0fwIqRAK9KZQB45GHJMu5QUgeS3RXCxRvV+1Fl7GEj7mQIJeQgZlAgT3jWqRru687Wi2npLRnmHunVhMb9W+AqTZKcXwhJ0rIyyege7Ozea2c1RDm3/m9fZVJZiVh08MTSm8SRTVtTW+WkN6h4li2o5YpSZY9wRDzBvIJDjcokFFIzLebBSdeW/Qs2xv5XoUbPzqmJbIxqjWyMJH9Fp9wqvr1Rt/ezBIHXzaILJe/VMy7RUE4uxggyEPZfvoGv2QPBdij+zFkmCbkFSR8NiCY+4ii9jLIvJa7APSdbTgcO46BUeWeaUGxsOvGCRJOpWsiPmxVBnSS3eJVTB5igrDkL50zAPcEJWxkq6NkaN0HhfXfNhPlhegXTvCfdPHS7cxeUgHjuobeyxRHesrfHYKzPOaVYfjwgI47Xw93MleGEqSC+v09IOtpvI0/U6F85nbFEaAhFF3P7DDZdoS+sGjDHn1bR4qdJ5pOYxYBUok3FywaMU9f5b2tIAwxJ1DMmy60aPY967WzR3nj3aUrssV5DrAeyoDM1gaKCPWD+goCGSymmfUp7iEIBbHQEB0/GSFL4sDtePGrGsIu4oitYi/SAuxMlsrK/fzKWQEBJfrta/NcJ3zE+UNI1jO1uFlgOsPh32YC6tIlOOQyD
 9UClbXg5
 m1T3tfwiQVEGNn7bo1duWA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Bunyod Suvonov <b.suvonov@sjtu.edu.cn>

When a process faults on a file-backed page, neighboring pages in the
fault-around window may already have present PTEs. filemap_map_pages()
can take a reference on each neighboring folio and lock it before
checking the PTE. For a run of present PTEs this repeats the same
work without installing a mapping.

When a folio installs no PTEs, unlock it and scan the following PTEs
under the existing page table lock. Advance the XArray cursor past the
run of present entries. Stop at the first non-present entry, the
faulting index or the last index in the fault-around window, whichever
comes first. Leave the last index to the regular walk because a large
folio there may cover pages beyond the window.

The skip check takes no folio references and only moves the cursor
forward. Given the same eligible folios and PTEs, it can only reduce
the number of folio acquisitions in a walk or leave it unchanged.

Move the order-0 mapping code into filemap_map_pages() so the rejection
path can go straight to the skip check. A zero fault result alone is
ambiguous since successfully mapping a neighbor also returns zero.
For large folios, use the change in RSS to tell whether the mapper
installed any PTEs. Keep the window size and fault accounting intact.

=========================================================================

I tested on an Intel Core Ultra 5 245K with 4 KiB pages and a 16-page
fault-around window. THP and turbo were disabled. The timings exclude
tracing. For each boot, I took the median run time, then took the
median across boots. Savings are the median of the percentage changes
across boot pairs. Positive values indicate a reduction relative to
the baseline.

Cached file scan

A reader scanned cached files of 2, 16 and 128 MiB. A helper kept
each file mapped. Before each scan, the reader populated its page
table, then used MADV_DONTNEED to clear PTE 8 or PTEs 8-11 in each
16-page group, counting from zero. It read one byte per page in
ascending order.

All three sizes ran on the same eight boot pairs. Each boot ran 12
repetitions of four scans per size, layout and folio order. In a
separate scan, we counted each non-NULL return from
next_uptodate_folio() during filemap_map_pages() as one folio
acquisition.

Holes are missing PTEs per group. Faults and acquisitions are counts
per scan. Both kernels installed the same number of PTEs and incurred
the same number of minor faults in each case. CV measures variation in
CPU time per page across the eight boot medians for each kernel.

Small (2 MiB)

Order Holes Faults Acquisitions  CPU ns/page   CV (%)     Saved Faster
                     Base  Patch  Base Patch  Base Patch    (%)  pairs
    0     1     32    512    128 61.16 39.31  1.03  1.18 +35.46    8/8
    0     4     32    512    224 62.35 47.06  1.18  1.66 +24.96    8/8
    2     1     32    128     96 40.83 39.98  1.75  1.29  +1.96    7/8
    2     4     32    128     96 43.40 42.07  0.68  1.23  +3.06    8/8
    4     1     32     32     32 36.32 36.49  0.35  1.00  -0.10    4/8
    4     4     32     32     32 38.28 38.65  1.71  2.14  -0.55    4/8
    6     1     11     11     11 16.73 16.73  1.61  1.52  -0.02    4/8
    6     4     11     11     11 18.05 18.04  2.03  1.97  -0.73    2/8

Medium (16 MiB)

Order Holes Faults Acquisitions  CPU ns/page   CV (%)     Saved Faster
                     Base  Patch  Base Patch  Base Patch    (%)  pairs
    0     1    256  4,096  1,024 59.15 39.36  0.36  0.43 +33.33    8/8
    0     4    256  4,096  1,792 61.44 46.94  0.35  0.39 +23.64    8/8
    2     1    256  1,024    768 38.98 39.03  0.43  0.64  -0.04    2/8
    2     4    256  1,024    768 41.49 41.64  0.62  0.34  -0.61    1/8
    4     1    256    256    256 34.33 34.40  0.86  0.68  +0.09    5/8
    4     4    256    256    256 37.01 36.82  0.60  0.56  +0.19    4/8
    6     1     67     67     67 14.40 14.33  1.01  0.38  +0.50    5/8
    6     4     67     67     67 15.55 15.71  0.60  0.40  -0.91    1/8

Large (128 MiB)

Order Holes Faults Acquisitions  CPU ns/page   CV (%)     Saved Faster
                     Base  Patch  Base Patch  Base Patch    (%)  pairs
    0     1  2,048 32,768  8,192 65.68 46.36  0.74  0.87 +29.90    8/8
    0     4  2,048 32,768 14,336 68.33 53.72  0.41  0.46 +21.16    8/8
    2     1  2,048  8,192  6,144 46.34 46.29  0.53  0.76  +0.42    6/8
    2     4  2,048  8,192  6,144 48.97 48.54  0.49  0.39  +0.59    8/8
    4     1  2,048  2,048  2,048 40.93 40.78  0.33  0.47  +0.13    6/8
    4     4  2,048  2,048  2,048 43.64 43.67  0.57  0.40  -0.23    2/8
    6     1    515    515    515 19.25 19.18  0.60  0.35  +0.25    7/8
    6     4    515    515    515 20.25 20.49  0.71  0.33  -1.14    1/8

At order 0, the patch saved CPU time in all eight pairs at every
size. It avoided 75% of folio acquisitions with one hole per group
and 56.25% with four.

At order 2, CPU savings were 1.96–3.06% for the 2 MiB file and below 1%
for larger files, despite the same reduction in folio acquisitions.

At orders 4 and 6, every acquisition supplied at least one mapping.
The acquisition counts stayed the same. With four holes at order 6,
CPU time rose in seven of eight pairs at both 16 and 128 MiB. The
median increases were 0.91% and 1.14%, respectively.

Checksumming BusyBox images

b3sum 1.2.0 hashed rootfs.img, a 256 MiB sparse ext4 image containing
a minimal BusyBox filesystem. The image was built on tmpfs or copied
there with cp. The second read reused the same tmpfs copy. For
"Warm on ext4", the prebuilt image was brought into memory before
timing. Each b3sum process mapped the image in a new process.

Each case used eight boot pairs with seven timed checksums per boot.
For each kernel, CV measures variation in elapsed time across its
eight boot medians. Separate traces counted folio acquisitions per
checksum.

b3sum          Elapsed (ms)     CV (%)     Acquisitions    Saved (%) Faster
                 Base   Patch  Base Patch    Base  Patch Elapsed  CPU pairs
First, built   30.180  26.920  0.59  0.95  487482  61651  +10.64 +12.43 8/8
First, copied  30.281  27.101  2.65  2.06  487484  61693  +10.94 +12.36 8/8
Second read    13.515  13.505  1.43  3.55   65847  65596   +0.22  +0.34 4/8
Warm on ext4   11.649  11.724  1.14  2.72   27309  27136   -0.88  +0.07 3/8

As b3sum read the tmpfs image through mmap(), faults filled holes
with zeroed pages. Later faults revisited pages already mapped in
the same window. On the copied image, both kernels made 64,997 walks
on the first read and about 4,100 on the second. The patch avoided
87.34% of folio acquisitions on the first read and 0.39% on the second.

Checksumming Ubuntu Server preinstalled image

Each trial used plain cp to copy the 3.5 GiB Ubuntu Server 24.04.5
amd64 preinstalled disk image to tmpfs. Two successive b3sum 1.2.0
processes hashed the same copy. Only the checksum commands were
timed.

b3sum          Elapsed (ms)     CV (%)     Acquisitions    Saved (%) Faster
                 Base   Patch  Base Patch    Base  Patch Elapsed  CPU pairs
First read    208.103 200.539  0.68  0.48 2545270 903202   +3.77  +4.43 8/8
Second read   157.826 157.569  0.64  0.32  918292 917658   +0.35  -0.07 5/8

The first read filled the holes in the image, which initially had
27.20% of its space unallocated. Both kernels made about 291,400
fault-around walks on the first read and 57,400 on the second.
The patch avoided 64.52% of folio acquisitions on the first read
and 0.07% on the second.

OpenAI Codex helped develop the skip logic, run the benchmarks and
draft this message. The task was to avoid redundant folio acquisitions
while preserving the fault-around window and checking for regressions.

Signed-off-by: Bunyod Suvonov <b.suvonov@sjtu.edu.cn>
---
For reviewers

This is my first performance optimization patch for the Linux kernel.
I'd appreciate any feedback, especially on the approach and the
benchmarks. I'm happy to run additional experiments if that would help.

To reproduce the cached file scans, run these KHBench cases as root.
Each command covers all three file sizes and all four folio orders.

https://github.com/bsuvonov/KHBench/tree/8b06ae7a2d47010903150dd5e60352d6747cd2ad

  sudo taskset -c 3 ./khbench do_fault_around redundant_scanning \
      single_hole --workload-mode quick --repeat 12
  sudo taskset -c 3 ./khbench do_fault_around redundant_scanning \
      contiguous_holes --workload-mode quick --repeat 12

Git and Linux builds

Both workloads used eight boot pairs, four in each kernel order.
Git test outcomes and Linux build artifacts matched across boots.
The Git binaries differed across fresh builds.

                                                      CV (%)       (%)
Workload  Metric                 Base         Patch  Base Patch  Saved Wins
Git tests Elapsed (s)          41.697        41.676 0.184 0.119 -0.011  3/8
          Total CPU (s)       431.131       430.216 0.150 0.057 +0.213  8/8
          System CPU (s)      254.537       253.684 0.214 0.080 +0.357  8/8
          Minor faults    105,137,638 105,140,201.5 0.009 0.010 -0.002  4/8
Rebuild   Elapsed (ms)      1,138.042     1,139.614 1.204 1.007 +0.218  6/8
          Total CPU (ms)    6,534.857     6,538.523 0.099 0.069 -0.061  3/8
          System CPU (ms)   1,348.321     1,337.661 0.729 0.587 +0.606  6/8
          Minor faults     362,773.25     362,772.5 0.004 0.004 -0.004  2/8

Unless we point out that Git used less total CPU in every pair,
performance is essentially unchanged for both workloads overall.

base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2

 mm/filemap.c | 71 +++++++++++++++++++++++++++++++---------------------
 1 file changed, 43 insertions(+), 28 deletions(-)

diff --git a/mm/filemap.c b/mm/filemap.c
index 5895c9a7b..6b854639a 100644
--- a/mm/filemap.c
+++ b/mm/filemap.c
@@ -3891,35 +3891,26 @@ static vm_fault_t filemap_map_folio_range(struct vm_fault *vmf,
 	return ret;
 }
 
-static vm_fault_t filemap_map_order0_folio(struct vm_fault *vmf,
-		struct folio *folio, unsigned long addr,
-		unsigned long *rss)
+/*
+ * The caller holds the existing PTE lock and has finished processing
+ * the current folio. Never skip the faulting entry, or the last entry
+ * in the window: a large folio there might map pages beyond the window.
+ * Keep all the ordinary folio and PTE checks at the next candidate.
+ */
+static noinline void filemap_skip_mapped(struct vm_fault *vmf,
+					 struct xa_state *xas, pgoff_t last, pgoff_t limit)
 {
-	vm_fault_t ret = 0;
-	struct page *page = &folio->page;
+	pgoff_t index = xas->xa_index;
+	pgoff_t pos;
 
-	if (PageHWPoison(page))
-		goto out;
+	if (vmf->pgoff > last)
+		limit = min(limit, vmf->pgoff);
 
-	/*
-	 * NOTE: If there're PTE markers, we'll leave them to be
-	 * handled in the specific fault path, and it'll prohibit
-	 * the fault-around logic.
-	 */
-	if (!pte_none(ptep_get(vmf->pte)))
-		goto out;
-
-	if (vmf->address == addr)
-		ret = VM_FAULT_NOPAGE;
-
-	set_pte_range(vmf, folio, page, 1, addr);
-	(*rss)++;
-	return ret;
-
-out:
-	/* Locked folios cannot get truncated. */
-	folio_ref_dec(folio);
-	return ret;
+	pos = last + 1;
+	while (pos < limit && pte_present(ptep_get(vmf->pte + (pos - index))))
+		pos++;
+	if (pos != last + 1)
+		xas_set(xas, pos);
 }
 
 vm_fault_t filemap_map_pages(struct vm_fault *vmf,
@@ -3990,14 +3981,32 @@ vm_fault_t filemap_map_pages(struct vm_fault *vmf,
 		nr_pages = min(end, end_pgoff) - xas.xa_index + 1;
 
 		if (!folio_test_large(folio)) {
-			map_ret = filemap_map_order0_folio(vmf, folio, addr,
-							   &rss);
+			/*
+			 * Leave poisoned pages and nonempty PTEs for the fault
+			 * path. We can skip subsequent present PTEs under the
+			 * existing page-table lock.
+			 */
+			if (PageHWPoison(&folio->page) ||
+			    !pte_none(ptep_get(vmf->pte))) {
+				/* Locked folios cannot get truncated. */
+				folio_ref_dec(folio);
+				goto skip_mapped;
+			}
+
+			map_ret = 0;
+			if (vmf->address == addr)
+				map_ret = VM_FAULT_NOPAGE;
+			set_pte_range(vmf, folio, &folio->page, 1, addr);
+			rss++;
 		} else {
 			unsigned long start = xas.xa_index - folio->index;
+			unsigned long old_rss = rss;
 
 			map_ret = filemap_map_folio_range(vmf, folio, start,
 							  addr, nr_pages, &rss,
 							  file_end);
+			if (rss == old_rss)
+				goto skip_mapped;
 		}
 		ret |= map_ret;
 
@@ -4025,6 +4034,12 @@ vm_fault_t filemap_map_pages(struct vm_fault *vmf,
 		}
 
 		folio_unlock(folio);
+		continue;
+
+skip_mapped:
+		folio_unlock(folio);
+		if (end < end_pgoff)
+			filemap_skip_mapped(vmf, &xas, end, end_pgoff);
 	} while ((folio = next_uptodate_folio(&xas, mapping, end_pgoff)) != NULL);
 	add_mm_counter(vma->vm_mm, folio_type, rss);
 	pte_unmap_unlock(vmf->pte, vmf->ptl);

