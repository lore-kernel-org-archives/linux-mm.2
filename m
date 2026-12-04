Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 354D8606A33E
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 14:47:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BZIO/wFi
Received: by kanga.kvack.org (Postfix)
	id 461B06B00EF; Fri,  4 Dec 2026 09:47:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 412576B05B1; Fri,  4 Dec 2026 09:47:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 327ED6B05B2; Fri,  4 Dec 2026 09:47:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 147736B00EF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 09:47:18 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 94C4B1A033E
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 14:47:17 +0000 (UTC)
X-FDA: 85506578514.14.D25D1EB
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id E5DE0C0010
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 14:47:15 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="BZIO/wFi";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796395636;
	b=UzDZoX2Munl7LWIBFiHQkofh9d3AeTENjOeftjXBOBQRTIqXg34GdKYpwEV5QU2Ty4Irxr
	gSXio0Xk7rZ6j4aQo/n25zt7d0Y7RSx0QGIgLAntwuk1Qe6PkaCV4HMSV6Xas1O+17SFc0
	E6GZDfpExIvWJ0uXpkIH5JrNEHe2UPs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796395636;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dXSnirR8Vk/djBbxNmIpzwDriDNChpVrldsQKE7xcsA=;
	b=WexD02mkMFnGvKXDvRYhGwRvN1pFBojkHTFO/r/O5LNbls/hXS3MxX56lQ27SVYP5zmDkL
	6Q9mc3Odm+gOgyhy0k4wQZYF6kYirb632Y+U/23hrS1TGXECbj8ArTgIY4umDK9J9TyB5k
	3749JDIJuiyWPYNygNNyVpdh/V9piHg=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="BZIO/wFi";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CF91F46299;
	Fri,  4 Dec 2026 14:47:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19BAA1F00897;
	Fri,  4 Dec 2026 14:47:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796395634;
	bh=dXSnirR8Vk/djBbxNmIpzwDriDNChpVrldsQKE7xcsA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BZIO/wFiyp5cDyfinwYY+7S6uTlPHhAGZp0DqyzfZSrlES5fUNCFtzRyZMSIeXihP
	 +lnz54EDbDDOBzfYYssIR7aRFQ/Anlk1WU0Horwn0XNmiGtRm3bnZf9KQHXraQ6qbp
	 ETH3C1Ay1CldQBmv0F8PPTxheF9I7uetKjFIRxJUVUhz+L9mnpYK4tSPs6undAR2BS
	 NSSoezfmYeeCQQr6NUZWl4xmfwQlbtjQ8AXYR1zXEEsS3BuySk0EfG1r57n5j9Qshk
	 HBNwWFt5jRFAU8V2WMr4j9iZt5fGSKvg7N6Hq74Le7cnmLAMePceyAgiaE0GmVry+9
	 Jkp76Pax88T9g==
From: "Harry Yoo (Meta)" <harry@kernel.org>
To: vbabka@kernel.org,
	akpm@linux-foundation.org,
	Hao Li <hao.li@linux.dev>
Cc: kernel-team@meta.com,
	cl@gentwo.org,
	rientjes@google.com,
	roman.gushchin@linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] slub: avoid duplicate trace_kmalloc() in __do_kmalloc_node()
Date: Fri,  4 Dec 2026 14:47:08 +0000
Message-ID: <179639559078.3525395.14944769243839504613.b4-ty@b4>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261204042323.94164-1-hao.li@linux.dev>
References: <20261204042323.94164-1-hao.li@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: E5DE0C0010
X-Stat-Signature: xptodtpppkxig4knaapiketr766ou6kh
X-Spam-Status: No, score=-9.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796395635-741575
X-HE-Meta: U2FsdGVkX1/qyE6krbOwJRvBvDrZW/Y5bwP9aWrG6rcAAIBHz3OCgcpVjxTPKJi4eNRHFsggg6TeCEqM3kFckxH4+rW6RVA3QrtM2G83izpJCw5BJUcGcX+doFjRIAanAMCfdIOogfwSdI5fVU70x/g4TXB+KMzpUNZJNizDaNmfGrojF4geWHYDA9hIgdnWsa6aQaGcAq+Q+lNLFPl0bpuQ4jzdkdHCg9HcBJPwr6tj/WLawQH52160azqzNRCGGgWyPJJey+6SygC1UjLWrYk21N3fFpfQG6qw1S6PL4J+bfRKxwVjWZGuJubbGXAVjjgqTpUz1ocfbKjpvLvbN08MvyXB44yw2Xt7m5Jlw/YG2IYd++qN69SGRGvNVsUdlANh8XG/Fd8EEFLyBchI7aaSWvsb+ymGG/65xzoOA0q+xviK9s2qpOhvucOf8X6m0HDnTfvsKEUa4JtYH/eWwpbt6VEgWvIT5LUdb6IzPtBCQ9iMNZbTNT59+lo7DF9/CMCVdkAA7DFqudL6h/4105rBjYrYg9dShlSKY+G3dAbf/kfSt8tgfSr+WHh0eVuUXgNGLdYWkzRTnvL5bTNCLqHBj527hlbgQopvJfD4CjWyOBpdDa8jbCISbkcsR+Cb7ka+p2VgwKOxR5m6FGX6/2mEVOJ7HifT0MIK4LJHFCje2ZrjpCaR42c0+ctloDPY8RB7D7S4pZlyGPRFYTE9VnnbpqX3WMnSfXPMnrPqj6I2JjFhKjaYDl8gdtnPINkkAphji7vDGH6KXFtku3xRP8WfmPlQLIdNJRv60vgfTAPNxgVm9hrMwMrgcyUlMnibFi4AsJjpVRYcvfJcP9dHvDUXDrvSJdVQMDw7bNbnO1qo9oO4I9OGeBLQO7WSMkOEL70qZXIRDJcNi9+KcP7xtu8xQkGgH2I+KnxBt25LJPsxuzCjrKU2QDp2UUa01B5BIVY6ovRsmpmEFhKPvDp
 qqDWatKA
 aHLn7Mr6o/aPNVuO/8wLrYzQ0yR1Mxv+tm+S0B7Gil0seWVKBRGU0yn888RIdZ1eNQhfV187P6+qwXPgt/YdAWgKkqpDb5T7HQnlh1blnPm0SM/IWESTAc52vT9KgcDopDeLBd+Hk72N1kH5UIS3VPQaRHfUucpVkZNyVDZhex7g+rXc79qNsBesYQCiKVj0Zpb6Jm2kqos8qS/kdQU5zybXnWRgQEtxJXETnP1qcsS0STXB+4pj1ZRe9eQhQ4pQMapRo8K9VNSl2+rBtEXaGjh6z8t821hFoVoDotFxQD8I1PrBUsLdludLTP9HyD8s9NL7WAx0AjWUO1lHMdbkoKMfowg30ZeLoPD9lwhtnbr862ljxLgLUSlHMjAS/g+UzMLvRh0sZTn7Jxa3lsTP3ySgOORCNLfpH+UAFWTVrlxzYk+EKEigeRh+OerMwaiJpuZeOOUllUZjNn4NLki54yBHHmde/WyRYhLlR/3z0MQqml7jkzUU60rb+cH3In8Bmk0VMwrICGqrMDiI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 04 Dec 2026 04:18:16 +0000, Hao Li wrote:
> The call path __do_kmalloc_node() -> __kmalloc_large_node_noprof()
> results in duplicate trace_kmalloc() calls.
> 
> Since __kmalloc_large_node_noprof() is a thin wrapper around
> ___kmalloc_large_node(), call ___kmalloc_large_node() directly instead.
> This skips the trace_kmalloc() in __kmalloc_large_node_noprof() and
> eliminates the duplication.
> 
> [...]

Applied to mm/slab.git slab/for-next, thanks!

[1/1] slub: avoid duplicate trace_kmalloc() in __do_kmalloc_node()
      commit: fba07bcaada3a6cd6149725422e11ca4800726f1

-- 
Cheers,
Harry / Hyeonggon


