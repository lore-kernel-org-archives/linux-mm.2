Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 77DE1606A689
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 15:31:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fYtQFvIP
Received: by kanga.kvack.org (Postfix)
	id 717A16B05B9; Thu,  3 Dec 2026 10:31:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6EEED6B05C0; Thu,  3 Dec 2026 10:31:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 62CE16B05C4; Thu,  3 Dec 2026 10:31:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 47C6B6B05B9
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:31:31 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id D2B6216075E
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:31:30 +0000 (UTC)
X-FDA: 85503061140.22.58A117F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf02.hostedemail.com (Postfix) with ESMTP id 12B278000F
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:31:28 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fYtQFvIP;
	spf=pass (imf02.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796311889;
	b=bmVU8qvPbTBnWpF4ahbWVkiPwg0Vjnopt7Ib8KHzWbAjlaZfq/nRu8+b95wcnNGjjBn0h/
	GSPSr+ateWLCeIQoZRORf/gTcs6/J9jNTnCGwuloEbV/gqd99XsfEEB1ZTQ5D4xHlThTpR
	jFsuzcBpTnHqKUY3bmqnwLzcrsNa2+o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796311889;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ylIREuQpDe4vaLqJQaUBqvAuRd6gT9guJd6D3d30kC8=;
	b=RXK9hM0tNK9k/0gn9vA0pZ8DERoPL/Rf3Y2nRYI3mXG1DRSgDPbWzCY9FV64+Nd1/dKL4I
	6I/FWt/C570wULkz6vmBdJOihK8GNbxKpuiee9WgN/GyykB6yrOXRTV/VcNidzfqxfP4i9
	i5YaqIGR66hemou4WeDO8h4Si9C6U8Y=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fYtQFvIP;
	spf=pass (imf02.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7FA66628AA;
	Thu,  3 Dec 2026 15:31:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE0461F0089B;
	Thu,  3 Dec 2026 15:31:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796311887;
	bh=ylIREuQpDe4vaLqJQaUBqvAuRd6gT9guJd6D3d30kC8=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=fYtQFvIPQgUfueu26QuyHtufuxqjOyRzotrdEJzhkvtOpksDdX1aO1ssFPrx3PFfC
	 WSnBDgMCQ+F9J5q+0OCHinBMd2faBh94+EKFi1glEAtYC5e+8M7FmAx84rPpZ+x+fz
	 +rOX4HkDXfrYN97YPPVPxB33B0U7tNQg5qvJ69mtogt+tPx72oE3XBGiGwn8lKmSFY
	 ENslhi+J8wlD7nrsksRNm0/aMcy8Fk6wJ/3DJy6IyDCkq1EYcNtSdG3hbiQSUq6TjZ
	 62ooJGfL2H3aLXuldWJs6W8p951hJszju9U+1SdWl0Df4KoHPsTwSN/GzIBheyDdEc
	 k1nIa4bejpRAQ==
From: David Hildenbrand <david@kernel.org>
To: David Hildenbrand <david@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Nikolai Dokutovich <ndokutovich@gmail.com>
Cc: Shuah Khan <shuah@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
 Michal Hocko <mhocko@suse.com>, Xu Xin <xu.xin@linux.dev>, 
 linux-mm@kvack.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261201191644.44219-1-ndokutovich@gmail.com>
References: <20261201191644.44219-1-ndokutovich@gmail.com>
Subject: Re: [PATCH v5 0/3] selftests/mm: skip tests when FOLL_FORCE writes
 are not available
Message-Id: <179631188467.8564.10584230986448999983.b4-ty@b4>
Date: Thu, 03 Dec 2026 16:31:24 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: dfpc8x8tnucabqgqno81wx3breh7hdr4
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 12B278000F
X-Rspam-User:
X-HE-Tag: 1796311888-130497
X-HE-Meta: U2FsdGVkX191W8f4Dbkzn5y8nla90VJZMW5H3sRyqQ0R2UkzX3fteOZBBxHTS6fMDoJzPAwMqvfJ4Bn5MO4TZZLF6ebWa2OiI4BSrEz/zs/meK4UnQBRSTIVkn7r4m3KJUwo3Q9NoeBHWBlcGEslSgjtVPNq/sdIsQvfgxfw3nSUmmpbhqQm4TGLh11Wu1ZdlcX76olDUABbKaKCyoiXCvmSIxjagN1AwftWqyi+/1Gzs7mgMIew8pE7sIqe7NADCt3UG2j9mX94gk9sTazvwe7dWHLAUcW7fB6RvpgRmhIfB/iuPQQmNK8apncw9/XUD6yhU95yeInpHGxvkYbdqYONy9pauVx1D6MA3rE8YJwJPhNaC5XkHek/tzeWgKCavFAPngxBWiJmwyuWdEvkNGqUm9xV0oQiswhaLMGvpKjcSCMLO7FppeXmKW3I+xHubxWV/TpmRXyqnfqugTR5yj2iptmHZ/Hz3m1Blz1bM7CyXhUXa5kvcpDW3z8XOXS0Z0jX97sXhS9tGpCh1qVsXURUwlJPHvFT+mD1F6S7tbJUxK62ek8TDkcYAGLJMCpUlMsXpMGRGVVOkfCSycXk3OEq4Q383l12FGLSkusnaX32eAptJ9nVx5uBwjx671cOSmtUUEnbDHKX1T6BR+YIZ44NTmVTkPUsUYILnLio2ano20GquP0LZ2AlFVHztC/mXYkJaezoZvGdNmMKiJUKMsV+rZOBoNHNn9heVoC3NVaZf936SmG2riuphDrLeTDEQBtobCfqsQ17zoAQamzAeWwHJAODl0VNoPuEHQVu81+VgW+H9CyI5ik8Y461sL30JFllq0OR3q1eLyTs4MknaZ1hvyvmtnmaBf5sPOpc8a9EUKukBkEfRTNHIJ7ESErEbpZxOFfoFS1cFdt6OrfSViO092XulgQFWEdqrJEDj3kcY/JhXa+W67cltWEsXtM8pSoeGMG6s9g8lQ9ScSn
 /bDAiGRz
 +6ApqJjmBIVZKCXMxOee6qKxTDapgWc3aF/kcR5OME3WGPmhZ+EofqtPHZwScl+jKk6VfaBYBLPPM8xzSZf687912XdnxjNvwTXvEslIqm2zI9zlkWR9jlyAxC5wOIMugh0xqCCSxuW66HMEAvILaCuUoCpXWPY6usEB4v85drmxjfyZ0vgKf9JUTQ++HXRHLsOJZ9/+6yK3ELNbqkYvplspCVdGhkjk6FraHSh+7bAsbkMnG5J1JpyNmD8unnPP8RDrHK5aX2cD95WBrdUWDgtFAXomhkbBIdi5UQw9bjFNloCaxy0/ELlmW31hiH9gIa1V6ZG0ued/5rhN94W3dt5sM02goNBygF2o2OEbsloo+sW1sj/UdORuIuhJHjTuQwPO+aNlumFGkGDp2X/6EG79CyXbt4Yjcnnn5PNM88KPKu0tIfupJ13b5dBvlgFuIrgMXaDvlmkE8wFTQnJbT4nAkySrCu0NQRtgwuIEIJnX4kfH/Mn4bwfeaE6cQAO9UsIsdHDBCOSkh67Q=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 01 Dec 2026 22:16:40 +0300, Nikolai Dokutovich wrote:
> A write through /proc/self/mem into a mapping that is not writable needs
> FOLL_FORCE, which CONFIG_PROC_MEM_FORCE_PTRACE only grants to a caller that
> traces the target.  mkdirty and the ksm PROT_NONE test then fail instead of
> skipping on a distribution kernel:
> 
>     not ok 1 write() failed
>     not ok 5 ptrace write failed
> 
> [...]

Applied, thanks!

tree: mm/core.git
branch: core-7.5.misc

Applied patches will appear soon in mm-next, followed by linux-next.

Please report any outstanding bugs that were missed during review, so we
can either drop the patch series or decide how to fix it up.

It is encouraged to provide Acked-bys, Reviewed-bys, and Tested-bys even
though the patches have already been applied. If possible, patch trailers
will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. Further, this is not a guarantee that the
patches will go upstream. If in doubt, please check the listed branch.

[1/3] selftests/mm: add a probe for FOLL_FORCE writes through /proc/self/mem
      https://git.kernel.org/mm/core/c/39aeff5a
[2/3] selftests/mm: skip the mkdirty ptrace write tests without FOLL_FORCE
      https://git.kernel.org/mm/core/c/cef3c46b
[3/3] selftests/mm: skip the ksm PROT_NONE test without FOLL_FORCE
      https://git.kernel.org/mm/core/c/fd420b6f

-- 
Cheers,

David


