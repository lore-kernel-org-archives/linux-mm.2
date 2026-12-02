Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 074B7606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 08:21:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uk8jQVjH
Received: by kanga.kvack.org (Postfix)
	id 283B96B05D8; Wed,  2 Dec 2026 03:21:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 25AB36B0605; Wed,  2 Dec 2026 03:21:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 197706B0606; Wed,  2 Dec 2026 03:21:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E72396B05D8
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 03:21:20 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 02C1C1C21A0
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 08:21:19 +0000 (UTC)
X-FDA: 85498348320.12.EB08CCC
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf29.hostedemail.com (Postfix) with ESMTP id 574AB120008
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 08:21:18 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Uk8jQVjH;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796199678;
	b=xTs1cofDh01h4P9gZ393JeeP5EBszVpW+RTErZfJriiO82FP5ZeZ7mRwbZ6Dm3zMYqaZHn
	B7dGwqnSSchTxu9IvYFvI5Mdn2RNv0vzgkSzz9v/M27ir2eqZ5Bl1WnELkKPmSyWR0RwgF
	9lU5LhoESNPfdxzbQ1MNCWjBznyy3wM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796199678;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0SAHOqTXDc1On7kV9m0I9Lp/3PM1ZlqT4uR7B2aG0LM=;
	b=GVix7Madra/Lcx7mG8Ft84X080FbF7GlUzCcgwfs2IONZzkh3TeI45mp/YwQ1NYj3YGFq2
	+RJVdsBp1Xbktzv7h5FvPoKsvrixJkPQcboa0mXYuMoQR/oh2FaFeVWj58keLi7PbWVFA1
	96KxgvJ4mwWebL7EcZ0GxPpdpeDG6kE=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Uk8jQVjH;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F3008621D1;
	Wed,  2 Dec 2026 08:21:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 928E81F00896;
	Wed,  2 Dec 2026 08:21:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796199676;
	bh=0SAHOqTXDc1On7kV9m0I9Lp/3PM1ZlqT4uR7B2aG0LM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Uk8jQVjHXVH8OtvJfZ6v1KKC1FlRg7hiawwhTHiAVLwpmwwNba+m1DM5VP6Phi/N2
	 DQAeq3SHfn8MDz2GDRMh4nn+YFYZzLv7fK1/DfYANZQahyTDcSxOMsl4+J3BbzU4yx
	 DRchNkvebkqol0NQhjezKCQY8myZtZZu+akMO00w5tvNw7pR8z1IBOGybXf3T6ZogP
	 7AD3Wo6v0Bvmx0lTh15VaXtkUBZUkPD3QYifYV+vOHXIa47GeOBgxjd3uttv1zmZ2u
	 lI5iIn8LXoGxYVzf83IArSUry0AUQBEpXj8kk9RKISjAHW5WvhVfmq75E+KUtYaRcG
	 56yC7gMYm5SRw==
From: Mike Rapoport <rppt@kernel.org>
To: linux-pci@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	dmatlack@google.com,
	kexec@lists.infradead.org,
	pratyush@kernel.org,
	Pasha Tatashin <pasha.tatashin@soleen.com>
Cc: Mike Rapoport <rppt@kernel.org>
Subject: Re: [PATCH] MAINTAINERS: add irc channel for live update and kexec
Date: Wed,  2 Dec 2026 10:21:11 +0200
Message-ID: <179619962353.1024940.5403058615872760608.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130195743.2953832-1-pasha.tatashin@soleen.com>
References: <20261130195743.2953832-1-pasha.tatashin@soleen.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Stat-Signature: k486iiphte5ruowms85mhcyhosm64jqb
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 574AB120008
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796199678-778806
X-HE-Meta: U2FsdGVkX19ipCG6LSeKF+syoOHM99fTJ4mM7rktWF9SSvPmULENhleAoyepn/kN4KCtwfdId82sPlffkOvgwt1041KdcVNwhVFdqBiAOCT6iwY8d4qe3ZxKo1wLNvKIR8Rr3p0ymEUgdLNvmuuWm8xAoIIuuWyBf3BHSET2VuD3hMVIpbatFCOCuMqb8HvZ7AgVy8qjYVilgm9F4pTNfrxBXCO8aXwEG0iQcDSGbFJ9IP+6Xgw7oUpd+7pzHUSy2kJ5XxZE9RZwgxIDfgi38lDbok2EJkOlKbN8q+P2oQgZyv/vC60GzrXNz9TbQM+1ZXu+SRyKCTjKe4z9UJE19waABr/MjEAYrJNof3yq9d+QVlsMlYsVKNAIhIyeWb+E0xVUGgmGzHNLqLRw6Ahpu+zg6IyJA1fAblbqaK1iIcC8U6edD4LqD/ZfxVC5unvky9R1qpm02o0DXaQqbQifUsoDu+4U/3/vH4J//r5iLeotBX4b/LmY1pyohEskXcy64DcG9mD7ITxdew8VmXurlmlxAJPYkjGeRP+FefdOQuHcsFdczbxfLwOJricdwdNbp4TYfdR2yedWaKs5Y6bFQqPjmiDTQtVB4J8d8VTR2f+1D/75LC+wG0kpkTNVwdGLExZcGrWU+IxZHroceFYqLIvH+NKdqDIK/3hm3upjqUmH5jcrbexd/T6ICKkRRnCb0d6L2XmT81bA26AIoW4hisJZBsLgydthJ1tx+WMddHKtRW9UtJh5yFRWygQ956Wueo+EczAUabrJwfRWfHE+T0S1/wr0wdR9kee5CZV25FHLX7dR67ZFx9OOD+8kHJ6iIUQmKCd1yqNL2aNp8s1lVYK9R6gCr0dgZQcZwFEJ0z30bPRZhW/2NR2frKeZFQSVJBARDp3B6gZ7GxRzfLXGiX2qpnKGdrzysto92p4J9+7GK1WImncaD56Iui5afxa/uqVfGbsik4Kx7TzIWCw
 QRekx2vn
 PTG1QmpprfStCBbBRv0nM52rPvSki7ZNcGEuSPAq8HXEZ+DHEOJQ1YZKmDYOWTUIy3q7Fq8+5WlxT21gL7LgNzXepBKIQ/hMz4Ii40x40cGby63AP2M5g0iElkXBK9T9gEXN853ZoSEZrkofjFJ72++m8N94kRG6IaEDrY8qGEpN5TyIlP7TfPir5ROUt3TEAIhXN772VbwXNOQ+B9CC9efd9i888c4o/m95U8soBYfXsuUBSi98BTMmlB6YF/slmMXP3lpZZVdtb/PYqeOlQDLIwifEdZetlcRIVrJbzoUQEBhiUifx3eUhzKo0Gkzx0xZz/jUfbdHwB1UBI3Lu/0F5OR8Yaa/wKMjYwn7YJfsB96pRi7nhBxgoI7Dl5x4vsE5ERsiV/Ifh6S/yk7AUDFx3lyQLmRq1TfSPCmtmKvIGacFlpRj1EX1GZSe6Jkrw9LhC5G+QDVTOX4ksj9ikrA1RuyCpcT01+sZTS2Hj5glKjL1ea8dDSuvuJ+6rRfPcYU2JZG46+GvkFvy4YW7/0jRTTAg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mike Rapoport (Microsoft) <rppt@kernel.org>

On Mon, 30 Nov 2026 14:57:43 -0500, Pasha Tatashin wrote:
> Add the #liveupdate irc channel (irc://irc.oftc.net/liveupdate) to the
> MAINTAINERS entries for KDUMP, KEXEC, KHO, LIVE UPDATE, and PCI LIVE
> UPDATE.
> 
> This came out of a discussion at the Live Update upstream meeting to
> help sync the Live Update roadmap.
> 
> [...]

Applied to liveupdate-7.5 branch of liveupdate/linux.git tree, thanks!

[1/1] MAINTAINERS: add irc channel for live update and kexec
      commit: 88f18405adcff6de40bf1a2c41fd94008d6e67bc

tree: https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux
branch: liveupdate-7.5

--
Sincerely yours,
Mike.


