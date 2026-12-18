Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3B45B606A329
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 00:21:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NdFYvhw0
Received: by kanga.kvack.org (Postfix)
	id 1D4186B0736; Thu, 17 Dec 2026 19:21:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 137A76B0737; Thu, 17 Dec 2026 19:21:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EF31D6B0738; Thu, 17 Dec 2026 19:21:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id CA30B6B0736
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 19:21:39 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 68FA11604AD
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 00:21:39 +0000 (UTC)
X-FDA: 85555200318.07.3FF0B6C
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	by imf26.hostedemail.com (Postfix) with ESMTP id 83326140010
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 00:21:37 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=NdFYvhw0;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf26.hostedemail.com: domain of heyheyco@gmail.com designates 74.125.82.171 as permitted sender) smtp.mailfrom=heyheyco@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797553297;
	b=GV5C7pAK5qmdQytOPRWcgTTf1mKDd4F4XAZImbTIh3lyvw+lCCKDjYMBjNsxlBJPXJKhyT
	7Gx5I5YwSehvWEIvVf7qGMlbX3EHJ1UJE8Zxd03nzq1k9Ps4v9OmVU+hYjk6M0Bp1BcvbU
	W0mMMSwIl35DaRR2TuEJGBICSpsQVJ8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797553297;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hG405kEFHpKQ1zniXMHXpXozJ3OZINCMfV492kxOgLE=;
	b=lpjRTTe5bmvGzttfTHm+x35X4TmtVfAqgcAbP8fJb/B+BPVlctkUVkx1x70Y5DcLN+C89/
	NyjqAXKFa72Jv9ZMwPsFpMhFEcizbD+sr0Udqy8GKeBFIOuP8t82rWeyIZfpMXMdTwRV7R
	14VppzBBW9N/cg7Kn8S1vrJshxhO/kY=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=NdFYvhw0;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf26.hostedemail.com: domain of heyheyco@gmail.com designates 74.125.82.171 as permitted sender) smtp.mailfrom=heyheyco@gmail.com
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38a18d15c4cso2132672eec.1
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:21:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797553296; x=1798158096; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hG405kEFHpKQ1zniXMHXpXozJ3OZINCMfV492kxOgLE=;
        b=NdFYvhw0JW3I6IxMZ6ewhV63J4DA9Oe4J8CqtEC68Ex84B761bH/aM9d8BOAEk7CJN
         M5d0Cb64p0HKEXejblbJyuwZdrCmUlq9KgT+hp7pdlMvMrFOJw4cSlNs4Imnbn4HNSHb
         N0W3z195zZWXvz1xnswEmnFurl+lkYjxTpm63qqkGhWDeAAwKkNyuAklX0z1PkErByTN
         P+0cEP5GBc3lTANeZPSKBk2dkwOGTYapr+NCMeelw+325isVWfoIccr0s6WUv+GYlls6
         nrCtI1ABArvTwPCxnFJQz3ZLq9hfolIkk048Jp1OiKe3faPIFdWxSBOs0o8VK1UGHdCC
         qaLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797553296; x=1798158096;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hG405kEFHpKQ1zniXMHXpXozJ3OZINCMfV492kxOgLE=;
        b=Y5DwPJ/wjLKUxyfM/hD97EsYCBzRF3fZO56p+mBp81ebG8sBNXcnhhoLP6Vbae57jJ
         WSh2Ws7hgqoWTHfDeM2+Zz36aEZcqhXxhyYPLTe5MVTmJzGwKykaiAl4ewUbjjdf+rY0
         MTP7xI+iRJO0v+Wv/1sHRWBvAzlrfreMbdauBHSdr9t57k0M0744SQuB9LxzJ1Ta3Ta0
         laoh1Ux2Fwosj9cciVM08jFSB+pg7BhuRf1a2u9AwgImYEV10WMvVkXmvpMSyQwRlhQ/
         Ap2/xlMCKgiSY7JGl5IDLsJMTnUXvYsKENIuXFQC4sPDEm+N+is6qIGsXVDL5ErpZ9jK
         qyzg==
X-Forwarded-Encrypted: i=1; AL+hErH0uQtPuckvvHj/4h4PnGqBH97mnH7KrhyHFy6WZwPMGLBt50faMaT0MqQMRrPb9NQzgf1chvVD6w==@kvack.org
X-Gm-Message-State: AB4q+uF9c2tZr3zKTvOmXxsXaSJHLI58aCZ4vkBx1GZbwKQ11tmCvMqV
	2GduWNtzFCnNWkk7+XOqw5Nt4Nm1rtk4biEWRHlGK30On3aVVOlSoZUX
X-Gm-Gg: AZFdTZd6dviHX8zsMaLbFhXxoqhXv6XrazvbB5B397uBLldcq50jwBjw+jAtopr+5Gr
	6vznfq0I/pK2zmkBuUM3yQuT27/M/pT4qbtHBFELoNylsSPPrfqdLV6mM/4UkMtTeCdiDA26a3/
	MBeYYNaEVwgo2Sr2u/WoiViURO0pHq5+YVMaBMPq0R9/NrUasUcy08JNjB0hAc5np0D2LD+hlgh
	2VH23x5JtTUjlFKutRWscJsUt2sdKNkjNrFAARVFTCFlQ5/8+Jsa/P9hAI9qlA3EllWAyUdDlbZ
	0Didp/gW1j0N2oxN/2FG7Joo1YYoCBvSGXyu6QGYNXbUVknXSniJoyLLQFIGzBEd+ww5smzetKG
	wAGewR3x6o3H2UvMNV9aq6aSlhGGTccMEB1GVjnylV0Q10h4C2epaNfaM5ER6A7Nr6vdYpm21KL
	C2BMdJjnKH0t4APQlyMjQ4IJWQHq4NlsW1KvZxLd92In8SBLNFLohnhiHnvh3cVAlG4gQbQEf36
	SITOjpjnK3npHcnuxUhEhLdQShQ0+qWG6bVTVhzPm3h46trg3JbIUP8UwVMjkK00Z/oEamsgj7X
	xa/fGgLKR0ZPXOsGCJ3bRlj5SfVJ5n8jPceHKK2h4c9KKVG8q3PZPXX6hpoG71GE1oExtHJ6ZRq
	XHz5us8Rscsje5HnIMpxba5UKagdVLZE5
X-Received: by 2002:a05:7300:2d06:b0:38a:7bcb:a89f with SMTP id 5a478bee46e88-38a84d62936mr360283eec.16.1797553296159;
        Thu, 17 Dec 2026 16:21:36 -0800 (PST)
Received: from dev-oss-0.tail8d7c7c.ts.net (c-73-70-201-200.hsd1.ca.comcast.net. [73.70.201.200])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a5a05ec8dsm15563256eec.21.2026.12.17.16.21.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 16:21:35 -0800 (PST)
From: Qian Xiao <heyheyco@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Matthew Wilcox <willy@infradead.org>,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Krystian Kaniewski <krystianmkaniewski@gmail.com>
Subject: Re: [PATCH v3] xarray: fix index jumping backwards in xas_find_marked()
Date: Thu, 17 Dec 2026 16:21:34 -0800
Message-ID: <20261218002134.2529324-1-heyheyco@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217112009.145e83b7afae607c5fd862e7@linux-foundation.org>
References: <20261124213424.2224554-1-heyheyco@gmail.com> <20261126190847.3064508-1-heyheyco@gmail.com> <20261127222110.3755894-1-heyheyco@gmail.com> <20261128191203.6d8a42b8a55809048367f903@linux-foundation.org> <20261129235255.848478-1-heyheyco@gmail.com> <20261202170644.8b79f3de9e4e9c1df1b85e0f@linux-foundation.org> <20261217181132.2249852-1-heyheyco@gmail.com> <20261217112009.145e83b7afae607c5fd862e7@linux-foundation.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: rkkypcm7mkafmu1kju57rdbpaf6y43f4
X-Rspamd-Queue-Id: 83326140010
X-HE-Tag: 1797553297-15742
X-HE-Meta: U2FsdGVkX1++0TXZAnY4HmvTAVtdBff0AvPmEn9DzcejjhDRlckujuprtsYnm+vTA8K9BOpFlz7eIqkcdrhU+plMBjpDl/g+RL0p+N1iI8nl5G0j/Qg7IQAIFg4svPrCeSpblBL23NdPdubvVr4tMe61vnv+yvYWE8xj71iV2Imo5iZ/hkalxvAyCJfccAPrEFbFFO5Wu57EKetrGi6zSF85mCfVrKroTdUxcVdFvcnKMQufoCXx7ADwuJDgXvx1rPcuN+GvghX0fo+z8AKKxuedOqHtpDbABi4jFPWjnypcDG60P9kYc5vt976uaOpBY81goowj6G4m4ql7ydY8ParjD8W1sLjhm/4Y1tOJIJnIRJ4NP/o20NTstAGTDb15IvDSfqsJRxn5bItIMTt8IO5jOmYW/hZJ4scbjcIJgox0oLtas1BUmfNIz1DwRFfR0vQUOt+L4VdGQPWMrcOB95y6xl62450mVRVphH7P1YGG8MJuQ3J40RSpOP1HDuA3zl3VViNMtdkolfkFg2nEZNvUkzQ+gt+VltW1RxbevVUUGxnDFnQGBvNv1xC2FM9UCTatVzywrpItGum92yUpz/7Xs957UFTiZ4n6nlgdI6KlLURzn6iE3TiEfRIhr3nPkP06P4TGiNITJ8U1vxKUqaGMYz7JyffSzVEkAh9H7ugQocO+W7DCXsHXmCgkwo7IWT28DDUUWOkmkzLGWTLeWw/Z/+IA9tbFu7iN2l0CiFAAhj3pa88eaGzSdzJ6OODH4fOxp9rJfRmRwVqi3/BfnBCKH9XvOF3SVnlgqD52NTkrFoTwNv6PWMoM69+kqhLqamt8lDEm6DnP/4bfDFQM15isC7z5TOTTsIPin3ATqpnxRX8iwWLce9fd+tuhoGMzuQ4LQafbRnYGMcLRjd9KBczK291ix4UWwCXlww41H3eweN74dmOS8rHkJPwSv0hFxqCnfxexKHXB7XgZmsv
 hRt9Hwit
 qhduEvdyQaHwZuZy9151V8yjeVN7Ak7DfoPV/MFWXCfamuvqrwCFMo1nCwhtwMt1TMUjKmCdN5MP77w4RfHNyh0Ish2+kbOGiGUiEUhhxRMod+y8iLxkJc2imZlOjK0YDCuxmg1G8nuV4ytDMdUTRId6zIV9PSf4hBwu1FCswyO6GEmHMwXYN4r9g0ZMdjSGAQ/90GME3+DJ2i1msb3/wkhNXqCUehgovdIXFTaL+Na57DGvzFtOOfTFbeHpkmoflAjO4eZjaX/dpIyDtLZ++EbLdhTGNDSaPZuMcvRpKmzAWBNHend7Nm0826bYQxmFbJ8Wl7AriW5UmPlWxAClR339PJFpUabPewe0G0medE8S7Fxo4vT7+nQo8vZjmVo0fXqrR4YQLWoi/0BR0nwqRbZKuf83vhm5yHHe/mICZwaptLRniNIhrUcO/xKrWCYtKkyKh4AGQS6JOwl5ahTYS239Xx5nY9YoSRQ0If+yQUsb1AXbtxTZbGNufGm8pNgRblwzEl9lk88pEfXAH7eN3r+VNsiWbw2cdqM8Bm8mUJ/MwYMxe7zV6kZxQNnVRr1vu3COiKJyMJ/zcyEBCNUAFvJMWuO5Zvt4GT8oMRTZeuayt2u9YhCr+/3TTs4s/s5Jyo8F20jS4+/K8ejmxyD/jt0qmg9IXKsUddw4RbhPUSyktZ3c=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 17 Dec 2026 11:20:09 -0800 Andrew Morton wrote:
> The xarray.c change is very large for something which nobody presently
> cares about!  So top priority should be getting this change down to a
> more appropriate size.

Most of the size in lib/xarray.c (+35/-1 out of +57/-7) is
xas_was_split() and smp_rmb(). As noted in the changelog, no in-tree
caller is affected and xas_descend() (xas_load() / xas_find()) has the
same RCU behavior, leaving verification to callers (xas_reload() or
xa_lock, per Documentation/core-api/xarray.rst).

If we drop xas_was_split() and check the canonical slot directly in the
!advance sibling path instead of rewinding xa_offset before
xas_find_chunk(), lib/xarray.c comes down to +22/-7 while keeping the
xas_pause(), xas_next_marked(), advance = true, and xa_find_after()
fixes.

Does that scope sound reasonable for a v4?

