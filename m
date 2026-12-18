Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5F8AF606A32E
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 11:45:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GzL3IRWe
Received: by kanga.kvack.org (Postfix)
	id 4AA626B05B5; Fri, 18 Dec 2026 06:45:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 45B5F6B05B7; Fri, 18 Dec 2026 06:45:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 371AF6B05BA; Fri, 18 Dec 2026 06:45:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1CA496B05B5
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 06:45:43 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 1C0331406AE
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 11:45:41 +0000 (UTC)
X-FDA: 85556924082.25.F17DC41
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf07.hostedemail.com (Postfix) with ESMTP id 7A84140018
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 11:45:38 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GzL3IRWe;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797594338;
	b=AM/LnjcI2oYAdLiiRb+qNA8g5zJ6GFhwYa9pWN2zIhqooGA6C3W5LaUKdZnGfk3aD4LU76
	SMxbNPy2UYX46mp2YjdXVAw1Xh7JC7ZqvtMjFne1KoZPPHSwImm/AioP5UpOzQElCC/NxP
	J5vlZwrVxZl7nNEc5XHn/ZUBYJhNX/o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797594338;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hYuWjzsipiowfwlCQTHnWDhEudKpCOTPx/4JBpDGWEM=;
	b=Vl8XYVEdGEagjzf6a6n5rZK82Z7lUu6awolLXBfNhbLZr7zY0d3znNH3ZqtVRTxI9aaeuL
	lVvWsLky5X8zxtK4sxorLh/5zAwgOKE65DX9/PEnW3WuXNN/Ri9DR9uUmKsz72OpkeW5DN
	jWVsAR8x8jsJPWwBk/6OOdVn8rhKIlA=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GzL3IRWe;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F03FB625D4;
	Fri, 18 Dec 2026 11:45:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5837B1F000DB;
	Fri, 18 Dec 2026 11:45:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797594337;
	bh=hYuWjzsipiowfwlCQTHnWDhEudKpCOTPx/4JBpDGWEM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GzL3IRWeNiGASrx9xdtTfWoJBI3Xpt5PIi0FMxP/CcRuw/M5pQTGVIH7A9YlCb7kd
	 BIemP+dyO5xy4UXsvUiaVFgOraTfUyAOogSYefXeTUX4Cot7j8C4hNcyy5nM5Y5CAC
	 5Ij1V0CpBp0VfvP+Kg+ECzZVQc9u4/TId0O+qbnVi59C3dPonfR9z/ugiOK5ZwQaCT
	 KrAuN9XH6xSQz1LV3iWSsi3JxbWP2OTeNbkezrGXcKIe1f/jhf/XOUQ9aT01bsbxCD
	 uxXYbsBUeqSZWq8qm8094L89W2CEIdD069Pp+HTknS/BJfyiPL2ApFlx6IVareVPpZ
	 l87BgTSLxSSZA==
Date: Fri, 18 Dec 2026 11:45:32 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Vikash Kumar <vikash.k5@samsung.com>
Cc: Jin Jo <jinjooo0321@gmail.com>, Arun George <arun.george@samsung.com>, 
	linux-cxl@vger.kernel.org, linux-mm@kvack.org, gourry@gourry.net, jic23@kernel.org, 
	dave@stgolabs.net, david@kernel.org, arungeorge05@gmail.com, vickey.nitt@gmail.com, 
	gost.dev@samsung.com
Subject: Re: [RFC PATCH 10/14] mm: write-fence anon demotion onto private
 nodes
Message-ID: <ayUcdszbYqgWoVZ1@gremlin>
References: <CGME20261217100705epcas5p140501981260d8c89c6fce9f17dfc7ed8@epcas5p1.samsung.com>
 <20261217175353.3734845-1-arun.george@samsung.com>
 <20261217175353.3734845-11-arun.george@samsung.com>
 <CAJBmuSiUWWi3CNruPijMEVLPK-x4GaxM8=hB3Do0LWYbxZ2AAQ@mail.gmail.com>
 <20261218100755.sknfuciwfuvrghmq@unvme-SYS-221H-TN24R>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218100755.sknfuciwfuvrghmq@unvme-SYS-221H-TN24R>
X-Stat-Signature: xf9z7wcz17bfeinq918nn4yd84arz7zx
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 7A84140018
X-Rspamd-Server: rspam07
X-HE-Tag: 1797594338-476040
X-HE-Meta: U2FsdGVkX1+UyR2BquGSVZQP2TNS9Y1h/r7qgQN3YIylNU3UzMN6CUfw8ph3OTLd38RczUGH1bgH4rkEHqWQ/vsJkj2MLGRCk2T10FfkIAa/QFV5NeNLyYxlM2ZcAk83pnYgpEGDTLJf6FfH+1FJiN56ivz/Bp104ZXJhAhIFjsVC6fPcas6CzgZTpoZEC+yOXAJsxhM6jkuMfsryq80GYQcd/zIuFxywNknWgb67QeP8lS1KtMlYu5nQruVo87MJqescFseYR53NsdBTUBSYNtNDgF8YXM85m7KH23NXyz+bqWl8GfwDLuvebr5A8wJOliqS9PoBO678OSjW/JpO0pgHbPHp9gvwPogJBjfQ0/L5gpZDLcH0xOYKJC2Ghl2rwSYY2g0aygij9dz/5iktO/DjsT5O8kYxjNZUifNZSykZ4nU7YZoyILaEPLz/PCfN4UIYeyIYFCilP9iKPvbUxwXdYlzTpxPtKJFsxKP2KE4n0WuwduhkM7ml2tfaMX0hH5i3kO6bVWXKend81EI+ziSw//eQS+iJ9C7mVYGmtpAxzbyfQe0hCIwhMs9ee4/oaXRliIcuMtjzUh830DrgFEzmIU0X+WYYsn29dni3GtcPg+1ujhb8HN7bRmux/gwHFi7iDSSTupv+VZJRvIDGV/SXMu9grRzV2FXb8ATzkZc0pb2myv0AYJ3LwEIk3SXjmTizrWM7l2VcIS2J+C5LMEnROMKg7Vgx2OW1aPmRsXyTH+eOMAGntUhFkDUeLggLBK1FVd0QfwsxDH9EDNa1gokxNiT1P3CydSHw53Zk0UHSNJC4RpFpPFUuL2WiBqAEBb88lQjmdhO/0BCn5ai9soqzSVF8XoaQ6zyjpxkKqs2S62Mlv8f1FdhYdrXkje6IR7YjkodeRJQaZqDKX/m70B4OIfHBpIMecybh3+p0pCu9Y1d/l82LY6Qzc5LtOfQ4FFciAjBQOdwFp2llIk
 uMFazcfA
 Uxa8tMiz5hKWu9maRsgJE6sf1HpwtaASG+U0Mf3Ll6+ibLMnPRa4nr/B7O3OchSckz2V4jLIvQ6QjHLsZ6DgUDLV5gzHQ0jc25cGS8Nx1XEeSDaJAw8uJE4sYjmNy2TC5ya+7CFNwdaRrJF0wqAD/N73d6fHD0KH6t1GzoR+nnn9KclqssUV5ZVwvKXEgdWI/JGwpbdYy9xseyj/4H4tpHv4D59Gdr+2UX7c7UOgP0x6i3sTt+nirvK55qc737y0yomOrp7JCeOtfeU5gcbOfIT5Kl3Z1Apine7zgIiRjOCzcDK0eXhDlBnPrzgqm9npdJQw9epangEamwbh855WVkYwjXPAdlgTGYTERtoL6MyVH7/SA0Wfe+bMw5xi88JQayvqrX+iIYuCO/JJcjg0Rg7MSLunLK/Rq4LthxnVUUnsiHBt2lmWg+wM7jKmlrZxDHdHkw4ZzYbaGJGQXEvUxqViZ7Hu3pwwE8foy0apAUasu8DGsUJfqfiGnMSq3cbncijAAr6vF40j1+KWc2wfctgqdN4dLDt9WMoGF7vSVvgcL46nTsxupux14nmLmogXDggqF
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 03:37:55PM +0530, Vikash Kumar wrote:
> Will fix in the next version.

I think you're not quite getting the memo here ;)

We don't want to see a respin of this until the private node stuff has settled
down and been merged upstream, please.

Only from the cycle AFTER that's happened is this discussion really all that
useful.

Discussions on an unmerged predicate are not a good use of our time.

Also see [0] :)

--
Cheers, Lorenzo

[0]: https://lore.kernel.org/linux-mm/78c81b25-b867-4825-babe-329090390415@kernel.org/

