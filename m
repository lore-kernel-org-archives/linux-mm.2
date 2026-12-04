Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BF85C606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 15:20:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VJVV6liR
Received: by kanga.kvack.org (Postfix)
	id DABCC6B05B6; Fri,  4 Dec 2026 10:20:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D5C826B05BE; Fri,  4 Dec 2026 10:20:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C4B796B05C0; Fri,  4 Dec 2026 10:20:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 5FAC56B05B6
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:20:32 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id E4839A04AE
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 15:20:31 +0000 (UTC)
X-FDA: 85506662262.17.27F6E63
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id 39EE714000F
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 15:20:30 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VJVV6liR;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796397630;
	b=y06HCGX3EnRy3mTOrnvZNZHPbVt/A4w2yZgtzntAZ7EVK1KMUDwrpVNbEf+9VWNjBu5JIJ
	LfWZjHL8Zb0N+UfUMBuErkltokk/FZ+HFmoYsKev48sYXt5hjTyrbSTkhqdsQeuRFUqP/e
	ComKrLJEJ4nT6atzXmh6ycnMBJDDpqs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796397630;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jsTrgIVrJ05qEZfyCta6mP/pqKnqIFSBKeqmLOxh7L8=;
	b=MuxsNBKiuzk3k1+jClnJqWZkvdxVFT4rLPzH9MyTZ4Lfem1zMMSq1zSmUVMBLj7KUhnAcI
	UaDfQodPP3syMEJVBdFtYCdIw7OO2NnB6+Zhjy5KFE2cxiu4ur3KsHKEZLKr3EQ1tYKftm
	/rvALgQa3vdtcaUHO+4+OKD5r+gQ6QQ=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VJVV6liR;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 23F3F45958;
	Fri,  4 Dec 2026 15:20:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B58341F0092C;
	Fri,  4 Dec 2026 15:20:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796397629;
	bh=jsTrgIVrJ05qEZfyCta6mP/pqKnqIFSBKeqmLOxh7L8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VJVV6liRuNpG56JozrjFsNryicMkGTN5/jyEm2WyeJa7j4ywCEPPkx1uqOCQz3BrU
	 D1ZventKZkZp65Rkn1eZnfOK54Wh1qDObQGxOVlUqqneKzVrbyWmHOAAtciCmsXWeI
	 w5L6LtDKiM+svPJZYAD4t4iMwCHw4rIlxD49d0erveewt2JrzV2piNNPWH/ktClh3X
	 a28gkeMzKGKA8C2QJi2UpGQGmfQmqu9SGzTTIXeNqXXFEdlnQnO8Md/YllO7hAnEJU
	 kzeUX6Uaf7Xe3j3Vqz8auRIM/3zv4hg77m3sCaraYaI8fFrLOtswyKAkl6CO1o+D1h
	 wVL5OLMFk0mnQ==
From: SJ Park <sj@kernel.org>
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Quanmin Yan <yanquanmin1@huawei.com>,
	Aveline Noir <jm5905938@gmail.com>,
	sashiko-bot@kernel.org,
	sashiko-reviews@lists.linux.dev,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH] mm/damon/paddr: calculate action walk endpoints once
Date: Fri,  4 Dec 2026 07:20:20 -0800
Message-ID: <20261204152021.582244-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <179636379461.1106205.7227742056101745798@skku.edu>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: hcpso31zee8fz17may8m33uszrue6u1x
X-Spam-Status: No, score=-9.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 39EE714000F
X-HE-Tag: 1796397630-593878
X-HE-Meta: U2FsdGVkX18L5/fFeUO/6ESB/d0fNbUvY5r7n9lYDOMHukqcjZyfG92P4nHZWrKhE2v5p4t2osx8zJaoF5lf5a0jg+wBTsl3XSueo7KwgIzV8bpcLKzg56N2g5YTP7EyEHqdtXJrYMkYKB/E0MDVKdpoGj0zGamPw/pvv62t2GRevokZnvhaI5pGouF1XQ4LlbtCGFGopSUmnLQC+a40HWW1cpYTRk8RgpjTYa1OUlVWYKBMRtUF7FgE72IAK+u6uOyizzwh2doX/bwgJ9mSsfrf6ZEywOLtaQlyqL6+OWzb3r2P5IE2a1oE4pPC2oMrgvOJEuXM93FSrLGmFTlduADiKmdhlvuD2iT9Md1Wf5qZ6XLgtbVbJMe/TIveo3bOYTNhjmd/qnoW/fOEVL+2LlxtiPE8LsxNSpMiXoT+ztWwxc8KUBsV7WeAyerZUThkFZkSPWDCWlsG54yH1RmZgDTnKIlXjbq8JdnUfY35u3+neQ2PeP29p5bBiEYBooISVORttAh5jayFzMDe1+xT+U+muSZWoFLZ2BNU0meE+CNukPpkhfXed5qEe8jnhpvD/gVhSnlojyNN+TWGnL6kCXVe+MITfeBjCfv+tINaEzlF8dSkn4tkVHfCDcLuZigXceIn47O8FHFm2vT0H/cPqZahiUjfoGsXhlK98yD0GRQDzA9OoPoCW9zVkZJtHtdIw8pXvKGeaFkaYJGOAM6rxjnZBA4oHCDooHLgGM2DlJ79kpJ/vLlpetYbzyoUHb5dpjFc2mcdhBRAxm3ytk/vgJ6xoHslqp8k5DnAdwyCIMemipjNigl7SmmyQ1WbzIyXknjTYUpAQ1nzFMyF1nZBjO+YlQaiA1pQcvFqT+Juep4wWy3ArlZ5E2EZMiFPZhISAD2lgAH5Prx6p32HQwSJ14z3fnZMkW6AMNPLzx/JWENjvxeX39Y9SFqoSJrZEyYHmejxXunLpQ4QgfgfvV0
 IM766k9Y
 aonPb5ONaCW6D/jRBB/x3ZREdRsRny9RhiuDPa3EAGYPZRz8md68GG9D+AOtcUeWrNdQbuGkJC6MNT/4S+3kx2BZUEpAiOCz2p6l58gYnqS/1YElU2+RS8r8Tp4ZPS1rKOAkpcgxD16Q2SEkTkO9GUmjeCMQV6rD87BfFNQks6JnZSXw2RQiDgF0WiB7t4oFVcNmpyIpgWzAY3JjxsRVGR8LmLTMXnbm11U5APTZ/TVQHNPE8/eQ4KaoXLTLCPJFcA+q1chROklr9pssui++xju10E+xhExuS6G6NRrnkN7Quk5/kx/7PjezNT8xVhcdLy1mATiv1bE9OZyDEx+Wk+ahiyTBJnTqdkfSW+U5+ORmqt4SP+/Dd8GgbzljnRp0q+WdyRYWc7ybZ2lSj9dPIiNB0rGEia7TfgoFrxcXBQ0xAAQMgI1WoYrSP2VDAGbgSWQuOEsVRhvKxVpY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Kyuwon,

On Fri,  4 Dec 2026 15:47:05 +0900 Kyuwon Cho <kyuwon.cho@skku.edu> wrote:

> The physical-address DAMOS action loops convert the same region end on
> every iteration. The value cannot change during an action walk.
> 
> Move each conversion before its loop and reuse the result for the loop
> condition and cursor saturation.

I think this is better to be made together with fixes.  Please refer to my
reply [1] on other thread for more details.  And please don't post new version
without completing prior discussion, from the next time.

[1] https://lore.kernel.org/20261204151755.582087-1-sj@kernel.org


Thanks,
SJ

[...]

