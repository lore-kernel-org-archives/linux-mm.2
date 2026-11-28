Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7EC0C606A31C
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 18:12:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mIuSp77N
Received: by kanga.kvack.org (Postfix)
	id 1F1256B05B0; Sat, 28 Nov 2026 13:12:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1A2326B05B1; Sat, 28 Nov 2026 13:12:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 06A1E6B05B2; Sat, 28 Nov 2026 13:12:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id DE6AB6B05B0
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 13:12:23 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 66F3A1A0404
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 18:12:23 +0000 (UTC)
X-FDA: 85485322566.06.E07E059
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf13.hostedemail.com (Postfix) with ESMTP id D0E6D20007
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 18:12:21 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mIuSp77N;
	spf=pass (imf13.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795889542;
	b=UcVdZEBKa7Fwxv/7lMSbToPtUCF4MzG6PyoqQkk3v+h+8sITmbOORbfb6KeWajrmKSKq0L
	lLWqNNeVlV4OFyK4WndTO0lOaZZdYHH6PBeEbo2sYYFG9aUtTi/6DCCNrE5qClRr12sEMR
	prrGcBvEVX8zlGsEUThGkPSN1n9/lvk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795889542;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ku/YdH+wh7gG7ORXWUhOFFSWR9aa9JxuVP7AopMyHRQ=;
	b=O2GVV9JZlbkHcxQl5F3khZ8kxbRT280ohs15IcEp5jpvv8oaLj5zR2oBEEhBWuTT/q3JPd
	VX7xdiARGwphe1VI2mjdM092QQzjS4CsByUDuIvens3znxe5H4uTYSiYfq+5gbZDtGmPC+
	Q+fM8FRqKV74Kj/c8Fpz7UVuU7xF9EQ=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mIuSp77N;
	spf=pass (imf13.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0D40443F17;
	Sat, 28 Nov 2026 18:12:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C47C71F00893;
	Sat, 28 Nov 2026 18:12:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795889540;
	bh=ku/YdH+wh7gG7ORXWUhOFFSWR9aa9JxuVP7AopMyHRQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mIuSp77NR6bxc+QquZxSZCHy/CsfzI36N5/Cqz2uoZo8vVKMjLDT2VOKN5GNl1lkv
	 ygYgzZJWG2q8rfSr4uoa6Sl3g8ROTzJniaxZhkEp9rMNOYKaBE8dsiDc3eqfqqC/Fu
	 Sa21xFog3/Tm88ZDqbn5cNiikxLLSFGZnECFwzk2iEMS46Xf4thlCD7PScTxBUNp8F
	 PUMyKsCCZsq382gwsUXRJYCN3TV4VS/kWz0Sa1+4Wt2TJX5mPjtrZ7+W0wY/O3znIq
	 onHTmn2dDWJ6I84oMYbOgRIBC1jQqhZN7ATkYnm6AGdewQQc1hBLrZzwy1u1pp6fho
	 Lo8yD8ZlE8exQ==
From: SJ Park <sj@kernel.org>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [RFC PATCH 4/4] mm/damon/sysfs: remove damon_sysfs_cmd_strs
Date: Sat, 28 Nov 2026 10:12:12 -0800
Message-ID: <20261128181213.169533-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261126210619.97634-5-sj@kernel.org>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: D0E6D20007
X-Stat-Signature: zffhyp3m4p4yqyujkwsi6ubi5ck4j3pa
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1795889541-824991
X-HE-Meta: U2FsdGVkX186afbYgYfMujeB8up99U9+Cdezb1ATOGWX8jxZE6eSOJY4EfdlzCfoI4iisS8kACI/vzElMV+ekd+gxuL3Lu0r03rIUIjsfOdXa/H09A6dln0gD6gN2DyJg/H713zD9sPV13+bTaeLOULb5nrSvppWjhMFTnVJ2zZ2SNMt+t7+1RH0M1EyT+ZDA+5W2BWc7snMaBIpKmATg4udAoB0vSF6z9S2ae121Nfg2MAjxxe49FL8Aw+w3tucxQEM0QYUf39d7I1EgnDNykBImt0eXLFNaGQF49tl4+PAwbVK/4qa5wvJc/c/nfm9oX9zV6K1y7g0Gr+I3Bh8WocrtlmnVYg/8pnaQKue1WDs8WX5ASkYHDIB5J4obi5v0MGgZ0S8covTbYWjJ0sadMa7BpL7z2VS52ieIy4FuT+L9tRU2YGkKJ4jfCY6aC4rdpHxaFpYFOiU6736Bxdt9I1QyY92BZUauVsSSW3znmiJxA/mhR/e8LseWO+sZ/wmiRkILP4Yh7xD0sLuFKYuQsG8H9cmqqUwdcBgPOj5xs8qpp0PYSFB8JsTNaE8UkeL1jbMnxXFxHsQIFl60KhIMiBGlbHOxTT8JKDSYPv4TPiKtEiT5et4NdKoq/dZogkwsGW9qSz38DetEDQglG9V0efuG1d/sF2Zxl/Mzt0bxXJQKD2eHsNL8q07iTP+LnDRcM+folX4vkFcORPmphSTYo+VX+lcejFIBEV+sN2NLMqYn8l/IRQlO8Qb0JybGfShEjOlwKb/w6/4fIjGvjw65tcYzvtMZUyRP5MtqAex8FSDgQiSs9Xc8xFoO8YS1Gmlx/RDrvLFc/GeEARqStSbgUCL/FwCR8xF4GjBgp281vr4vrAgh3aB6X5JQf/xeKUMHF+kw64pLX0u5IJoIYmvdk1fR5jnEULvCuiq8KrCr7X7p9G4TMoUrFc0a6goiVOcaQu5XfPuB3bAeWMBFNg
 lei16ydF
 myNmVogH/kLTicyO88CKLw5mNG/LfSkP3wYUUzev8C6/Vwjkgz2VHzgW9pjZ4LK/yfGviZsYfkcM0UxDR5DGP6PSI/hY5RpDTyeic8iagNhqydLRxkr2fORSYxWY0whrc8kqA4N+HZzuMcwip1Uk+UeJJbK4awyp49CJpG5oRFKVEx5I+F/k6tKi18j/zk+yTreYGQKejndvbo72AMug0oJmy9/Uq/C0W1/wDuKLvIPp2KS92IMgrO1Lzqgul58SaUvXDc+NLOQWoCpOD3UZu1KPaGX6315IY+HB5Et2PnApEpB18urM4eDAeJRnY1cG7ioeNO+EpN9sGSLKQ0dEzU1fNjcCQ1fim54mKx+gOHnTKVdzVFNnqIrWAGslh4P67oMpDdnGrqerSTdglUEzguW08e/rup0JhVnThV+jCrubT5mxWE6ZY++OsX8ZI1iuGF6EZvpQmFC3XHkCbG/SyeQy2FLTmVVb2naKZ29XA5jQOvgoVym9XIXmqzXxdB56F9WWN
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 26 Nov 2026 13:06:17 -0800 SJ Park <sj@kernel.org> wrote:

> Remove damon_sysfs_cmd_strs, which is not really being used.

NR_DAMON_SYSFS_CMDS is also not being used.  I will add removal of it to this
patch.


Thanks,
SJ

[...]

