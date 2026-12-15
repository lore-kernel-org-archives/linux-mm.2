Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1320660A2606
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 08:42:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dCreJP3c
Received: by kanga.kvack.org (Postfix)
	id 52B336B05B2; Tue, 15 Dec 2026 03:42:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4DBBF6B05B4; Tue, 15 Dec 2026 03:42:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 32EFF6B05B5; Tue, 15 Dec 2026 03:42:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 09D676B05B2
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:42:28 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 706AD160E5A
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:42:27 +0000 (UTC)
X-FDA: 85545575934.28.8A8BFBA
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	by imf10.hostedemail.com (Postfix) with ESMTP id A29C3C0010
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:42:25 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=dCreJP3c;
	spf=pass (imf10.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.42 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797324145;
	b=3eEK4DY3IC/F2fffUyP6CQUlQttpql2/wR2Pk9rQDw1NSkI5DfYCQII4lCXjA9+ccYDiRW
	Z96217JDKq0vT8EAn6Ai2EMpe2KfKzZy9eoFLIdJt1qTfTjr6PZW2+6Lks0V/OrwXsc/Qf
	D8Tj3Ovf70R8pgAbsVsjElqeK2eSn/A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797324145;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=q0lWz8S6McvW9bUlo8F8barVieUfTqyuZ7xM87u1+pI=;
	b=0uQ7P6ojB37+5Qqxqk/coFvkn+F+z6IpZlyAkzGZ4PChNJ6UZ6JVVGSHF+w0DnoaMExTQE
	/Li+53cxRJ6EDQ5kCW3dZlapEeCUgjxkdb+4A1QREdN2MFTLhED/4qo6uiekZ1c/ZU2HVA
	KYKeJ7/52GEvOha+8SQL6DjqgaD1UFA=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=dCreJP3c;
	spf=pass (imf10.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.42 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5ffcf1681so586121c88.1
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 00:42:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797324144; x=1797928944; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q0lWz8S6McvW9bUlo8F8barVieUfTqyuZ7xM87u1+pI=;
        b=dCreJP3cWqv0uZMODlVwvUGEWR52HuHWjlVOLVp8XoJsjN8vt73BD+1uxxl31MPCmm
         W5e/4lHg9r69l3xuu63i5F/8XtUVKYmyTXn89oDsW+TdKhgtIcVBpWFB0BUjNZrq7iN3
         UCP3tMvfiljYhjoGu4BIyUnySvv6UopPEqfOBN6FNjvdkA7/EFoOJZWA93rqszER/Qm/
         jU2QtNFjEirFbJ0BMjDUvqEnN2fDxF9NICmkQz0MoVotcQi975+E7tRnio70pi74VxTc
         poOEs7+fq6txO+QnXry8/VFQpev7yeBmdYsPkL74A99IvvWM4YkJaId/11V2ga4JuzX5
         1bAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324144; x=1797928944;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q0lWz8S6McvW9bUlo8F8barVieUfTqyuZ7xM87u1+pI=;
        b=mxvFYst5iV9IwxwxCT0nEQmVujuk+cDK4XqCU+zNBS5ALabrs2CYjaL1Ite9nVDSJD
         HcfmQ6G5iwtdvVjIjFXUbLWzTRVSIR+QRPJDXLQSinD12gA/tnGlhF3kSwYgSYYdbSyO
         /4yuZZ3owe8AmXPAQn6gxjaplayy2/xFVUFalAf7srVfZUOdLNYHQL7Z6KFXt8Sv0P3b
         BFu74Zi3yblfsYw/HfkDoTOtjd0U+DLhyvv0SxLuUJzk0omR+pJFQuroQpOUi3x+59+b
         TIoMtCKZYc7r5FIF8s4QLqD81+HpcCgsLaIXbo6PDMhTYFkLk0jGgKRSHaNBZQywfwxM
         2HKA==
X-Forwarded-Encrypted: i=1; AL+hErH+yAHJg/XzXHGh4EmBnUpUcuMAJJpUztk01wUlCwFDuojcoLz6d2+OucIzGKItA4QR7ltPJPMsXw==@kvack.org
X-Gm-Message-State: APuU4Z/N9uzdXO6taZjGTd/ftrEms3c+bw1Zsnryu57HeeO9v/zINxVY
	oaYrn+myXDs9MKgKlEdJnc1uF0ZVtKJ3xah9XN7UgvtrSV3sUmZ9SgQy
X-Gm-Gg: AZFdTZcHb20EQxAM+J9GarYx8MoeiT8R4JAqqUYqNjPCEeYa0P6MiJBXs8uM0OhPDWB
	x2V//PgamXWMW51C9XdZ2l+DdJZDxdyobhkaxDknp3ZcoiVQJcGaUz+bQjUgY4q/7EZBff7GukM
	82f8LLLzTPXpZVSfoJNq8WBg2SZ6+34SB9atr9kT05dLCa2nCwAZrwNqw50dOViSnvRpPm1kJEH
	qyPPR/4XlvaqZo+HGm+BtyTEsWum7UOs2xauoq4lK10xvNCNsQtx/HrwMW2tcfrDDkPzXgZsleX
	rSEPzpbiVCN2Zmy+iP0ZFjMoWjiCxuPCVoooBN7FcCEafpsQiNszC1dyvIBpIpsLk7W1q8wfA9q
	kJJBrUlOkWJ9VEjyOKyixfFbZij09Pl+emjOKosKTNxYgXWwNja3xvzOrtvX92MlTUcyQiz8fwU
	i+oc/sQUSMTIXQDPVWoAziiSINPXhSI5sXlDUKmAmoAiX6aR0ij/2TIHwJzUB4/PutSEhTZWVec
	Fbi7WVfrfT7ZsbERKG87vmXXjfU23sDJaLggRKXBa346osOzuNKMfaHs8KfQn+jjOU8+6p41Ngs
	DVUDK7UdxTIGY6etBoRYzzkc22IwWoiVsQYJHlpjXQD+1+n271pabwcOm/EbWvs=
X-Received: by 2002:a05:7022:28b:20b0:1b5:227:7d1f with SMTP id a92af1059eb24-1b783be71e1mr1287502c88.11.1797324144026;
        Tue, 15 Dec 2026 00:42:24 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b93sm2702177c88.5.2026.12.15.00.42.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:42:23 -0800 (PST)
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
To: hannes@cmpxchg.org,
	yosry@kernel.org,
	nphamcs@gmail.com,
	chengming.zhou@linux.dev,
	akpm@linux-foundation.org,
	linux-mm@kvack.org,
	herbert@gondor.apana.org.au,
	davem@davemloft.net,
	linux-crypto@vger.kernel.org,
	kanchanapsridhar2026@gmail.com,
	linux-kernel@vger.kernel.org
Cc: rientjes@google.com,
	willy@infradead.org,
	senozhatsky@chromium.org
Subject: [PATCH v7 01/10] mm: zswap: Iterate over all NUMA nodes in shrink_memcg()
Date: Tue, 15 Dec 2026 00:42:07 -0800
Message-Id: <20261215084216.426-2-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
References: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 3qninofjipeiic31w4mxqrsw16qgk74u
X-Rspam-User:
X-Rspamd-Queue-Id: A29C3C0010
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797324145-847954
X-HE-Meta: U2FsdGVkX19KDDsNAXM72G2Ty95OWJNtt4ZWPcm/30cnFdozbhv8Vo7O4fnVVHw4L7Knxqi6q3AdwYxL7lBDHiCKhzWkZj6bZAxUBejX409gvbTgYB4Ayb6+kx1o87PyjD8QcCgk8K3h1EcItiI98cOCpp1C1uoV9r2z/JIRfd20kufqwlImHAjitWa0Qb6Z2MNHn7zqX8HESXgS/CM7QSvLfLmV+EBjDwAf1pVpk7GBhYyMO3VdLjFh9AFKCB6bpmLd1b7Pkzs4cM23daVedLX2Cuvszr79LuFkJtMvyXWW6E2eERn84SeGhU96BDCKFapLG4bRakKMh71JeepKUf5p23MtLY4naUdI8YbU0pUzDoGLd0SS5IE2rr4uajEA5hpzA7ZZlLri7C6wPmiJxFY/86yNdcF43QrSOjEWBU3TfzYeZiGvONagjZ6SrdXMDrHuTo0hNz9deF3433flKS4qwpw7EY1RSz7XY7GfWpV+AnKBE52E2QnNkTpWPHR4juUNnBwHuBUqPts7triRtLcnKqr891cswIiq3KUSZeoYQQBmHv6ZiyvFAL0mpylLTvi7RlLIYA9phjPpGrE3r8hyfDeT+XGoSaaOdiHzC0R3+qInQQ+pV5BDXpNNTKzunHEM4+W5aO5c5brxHTG7tr7YLncvGU4zs96du3N7OJ2jbsMu6OPbb/SN0b5HAxsoTwgn+e75r5LNY/sJA2hv/6DhmHDCYvbzUmkdbgIVvGYGulXqktvGKLeRyYU9TzTMEIz4lvyo7naEgEqh1IUP0HhwtiWlZr4uQqjHicij4fFj+fNov7CL/YDTB7fJ9SN42QSQI/TxwPzVvacmz+yArlk7htJ81lBF1oyEdSJHKDYP4M7v1yepgdqbg1vQjRYbkscc6Oerg7YDaOyYWPeqKVZcsRXNiYd/BwxRiqz78kj1me/mkNrGFbLEtX1E/tatdj6el0UDznsmQ655CvY
 02V6xXLo
 BfvdCsvK4AESluT5PiOs0LhcJDocVsTGuwN6AZTjMSCd5zTq79ZuiyrGXe4/GhK1Uv8QNPW30y6wvwAhM1FK8MMMxRhQ2XsB+GGjICm1T99PKrb1dGzwmJntLcWcFpbb5KsfdLgV8bGTUX5Uc+vMhADgj5e/AY/b5gcLLSFZa4BEYRdfe6tmH2ypzVMa9d841KuwxVMsvgRF3f3YUfHEr1oe9W1U1AN+b5r8xss+/siptWVl5PFr72Z5Azs41Liw0ReRssAR9MWdWE6ZVg+RB/A9uZ0aD8+5skeIUoAprA3c25X3x5SLg2mDNPaOII+443lV+hdPsUemptJBe4aknMovq0ZBAHRYmnhTGIGhziLtAapbmdd+a/fthWKCGBWwjOhKMK9RxxrJTV3DhdDmTyhqZHl4m3FD6hoZ0s2nikv6eIA4ZsivwRen8TbxdI1GpeiyGo9LnJ3bZhAcfAjODw5b1rJg9ADpmBwd6AI8FbRMC9rDV+kux1lBrGuc6RQ7t6RMOp0yAQTV7+QbNEj2AKvkmmtYEKxpOExPE/1j/xOWeUWo86gqfmEBX+bZJj4yTmVJPGaNhtUl9Kk92nH1fGg4ylRUOvPL1fKbMs13X5l9MnCYnTne74dKQjyBVUFYhbzDo8ItssU8R2XzJngbYs2ZXLQk8gMWUQxo5t6A0up2L1c8h1iQRGbtgt00z7Z1v6NSoaSwGcqvqFK4eMk5ZBRiexIH4PZbGHAizgI1zAiNeODM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

As noted by Sashiko in [1], shrink_memcg() currently scans only
N_NORMAL_MEMORY nodes. This can cause the zswap_list_lru elements
belonging to other nodes (e.g. ZONE_MOVABLE-only or offlined nodes) to
be skipped. This diminishes the effectiveness of the zswap shrinker from
alleviating memory pressure on the memcg.

Implementing the fix Sashiko suggests in [1], by iterating over all NUMA
nodes in shrink_memcg().

[1]: https://sashiko.dev/#/patchset/20261208063714.20814-1-kanchanapsridhar2026@gmail.com?part=5

Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
---
 mm/zswap.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/zswap.c b/mm/zswap.c
index 7e580cd9c812..0dfaffdcf1aa 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -1413,7 +1413,7 @@ static int shrink_memcg(struct mem_cgroup *memcg)
 		return -ENOENT;
 
 	blk_start_plug(&plug);
-	for_each_node_state(nid, N_NORMAL_MEMORY) {
+	for_each_node(nid) {
 		unsigned long nr_to_walk = SWAP_CLUSTER_MAX;
 
 		shrunk += list_lru_walk_one(&zswap_list_lru, nid, memcg,
-- 
2.39.5


