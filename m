Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 69256606A338
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 14:50:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ajSjZ7gt
Received: by kanga.kvack.org (Postfix)
	id 6F3876B05B5; Wed,  9 Dec 2026 09:50:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6CAD16B05B8; Wed,  9 Dec 2026 09:50:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5BC126B05B9; Wed,  9 Dec 2026 09:50:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 37D8B6B05B5
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:50:51 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 1FDEE1C340A
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:50:50 +0000 (UTC)
X-FDA: 85524731460.22.8E65668
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf07.hostedemail.com (Postfix) with ESMTP id 7C39740010
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:50:48 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ajSjZ7gt;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796827848;
	b=1GwWLHrPnMjBavoONPoz+RiBhqJqsWKn1AhJZfzujgObA6CC/Y5P6OKP54mSsqns+1+L7S
	09UHJDmh38TAKCiNdjh6TJxFSxmCbC3quadDzEYcca/59cRlJFp5Rk01GwAm1GBjflIiXX
	Vj0t69zwkMb24SQ+6tLQzy2j3AFv3KU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796827848;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rgn/NrebTemypy9V4xA5Uj+Mi9cfTlAIpEzDv3PVXLI=;
	b=3tCuviNXKnFwYcCK5JyaR4c3XnrmQjroHuJzq1v7rLGOs9GeNVukYB796/qzB0Gd+TWJTY
	aI6vMEa1f23WvnaVo0SG2gzQ0x8HrYfu7QrGhstj6Sp+VXvRM+/z7K3Fdhpe+OsKGRTbaJ
	6OuEgBZpgodHsTpy6zr53QwcrdT1EWQ=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ajSjZ7gt;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A4321413D0;
	Wed,  9 Dec 2026 14:50:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57FD71F00936;
	Wed,  9 Dec 2026 14:50:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796827847;
	bh=rgn/NrebTemypy9V4xA5Uj+Mi9cfTlAIpEzDv3PVXLI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ajSjZ7gtYo5DaYyA0E+SKVMKrm11CUte88uaCOTeffOLbzq9rxl+MdVa2D+pZ24FS
	 rySU3ytLY3J9VeNjFGoTYrggO6sg3zM1CUqEg3YLXNy/Anj56nro47lpPV8HAIhsPa
	 L4egQXjV6fV0RMH1AgE9q3bpWxuBnZNN40MWlk1lXDXu53VcFSGK8PZwqhroef/IZF
	 3/rpIsNiPy5Iimb3geHtqvFFFvdita5/NKnTHfYgLosylNm5MX1xQGaZRWZlNKpA1Z
	 kAGCBQQX6fS1evEcqN/eNQ3wRZaM7ktTf/66V8N7yD6N1+IC0AYU37AjQChE9nEYBD
	 oPfyPktuC6W2Q==
From: SJ Park <sj@kernel.org>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	stable@vger.kernel.org,
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH mm-hotfixes-unstable 0/2] mm/damon: fix infinite folio walk loops from PHYS_PFN() info loss
Date: Wed,  9 Dec 2026 06:50:39 -0800
Message-ID: <20261209145040.88952-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209142639.87202-1-sj@kernel.org>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: kkmucgkaqi5jb4675oiw34ywgimzoo8j
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 7C39740010
X-HE-Tag: 1796827848-682472
X-HE-Meta: U2FsdGVkX1+s3lSW3cqV3iNEYkO2D2w9LoGRbr3CTbqJNKiCMFhgXz1ALY1M/H07GevQggyC9vUZaCVA6gb98Bm+NcSaGWwQwZZtJ6tGsSLQyCXhfghdsVAZ3FXIe0vn5hKQlrysgcbKwWiJy0JzBJh/EZ/eqaaH0KDB7HYGlhIi+Q1Aj8oryGG4KKxWRj8rV+NLOH8WyyIxcwc4GPIT0HVwqisgfZVnXFW5JQvZ4gArIjLk8Jxuoj0urnleCvaDVz0O1Fx7DtKkjGQs4J4yfgShtMWvxDDGVu9W03znM4ls3PCstt9QasEL5io3IUuugwdomPlWg/DSSP6GQZb01EdWTbguCDAno8BLEx1ubNL/EaTCmctAvf8IHqb076AbVrNSyB6jV8w4fNfoK+XwYd+y0r2JXUBpnMARKV4yzbeK8xSKikI3BfA5lllr/Tu5B8o0GImFak4RTLe3qQjOc8IOatNfY15OLVInznaziJ5uU7HdaCiSxdaRlEGS+eeIDJKq6zDS9tsNLMsEh56oF6uVv7OpU7rfVx5SylURAhuCcYedXu6mtflAlATrF0+als2ulkuAi0/XLR6x0tH25/AukUntexl9qckrJxf8k1o8ZU4fuX0k18aCpXW2DA+bvjYofQQFQpHAxrpRX8N7Sa89HikposRRxpr3jbT58hh+Uf7PWmBKdmXyDSwLkaHZnOW3EIOLgdzettZgWlqwNphCk5lw4GvuRhPGKa9lMhVHg1+UIDZkQ9SkGKNJufO+u6mpWDCpChu4vv+LFeVLn7KHBfRVADjDnvljVHvyiz5OyQhyargTDgFTr2l8InjfXLMdW0QSfyBZcO/jy+phALl8JBWpc3W7+1hPc7NLwbPUNNULC+sKJnbvSDdYYCcc1m7aTdwe1zLIZ0r1t/1z4wPxQ8cifqVpc08KoDX9cOcvH7jSycQKD28+nV9A2lpkGfkbXtaMoOKvvEaavlj
 1CZwyym1
 sdSEgc+AUHzex2BYimR0++j9E7dMSxP7RiDFHBOwx7DoQ+Y4agwn026FZfhUg/+TSCNxZf+tiafbIZPRtcdS27nqznjm9KFObdLFeDxXP4E3ead0NWaIkR5CtifvQpPVrYlJEaTNU0RdgT71lszVwfa60FeJr0jxbxhBbja6JG8qlby0LJa/XKtAFv/MvQaI+VBMZal+0dsuoMbI9AkdaO8uujagASs5YREL4HnjHOQf88yMXZS72bUzhdBskwmoDFlC9/mRWH1zZwspi/KTy9ZDBSMpSu7dPVKC4LwcjOoVFIQKrROIMjnmoHaPhTPSjOWZd+iZyyug616rlxTAJSDkCdmpVbI8PV77mCDpLWUvaQKx8psmdCbclQEp2tNi8hYWidCuUH8AFWCTMuSUNRkXmnZdTmCEI/WfV4phROQL5S6DVKEkyLyOQW4Mls2sdCZ/hwFawdbdBl9nHOwnF9dJNUFHVTAbY4pLJTwfSbGMqXMXgq25SHgQfi1qMyWvjNRqrdcq1tzSpTiTLx+t0yf57ipR+UfMpfMgRONiZbyflikp1FPhmHWJP7YeOSJP5XIanM10nWfjtLVY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed,  9 Dec 2026 06:26:36 -0800 SJ Park <sj@kernel.org> wrote:

> The DAMON physical address space operation set and the core layer could
> have infinite loops under certain theoretical setups.  It requires the
> system to have different types for physical addresses and pfns.  For
> example, Physical Address Extension enabled 32-bit systems. Users should
> also use DAMON with regions that have very high addresses that cannot be
> covered by pfns.
> 
> The issue should be only rare as sane users ain't set such DAMON
> regions.  But the consequences, infinite loops, are bad.  Fix the
> problem by limiting DAMON code to use only pfns-covered addresses.
> 
> Fix the issue in the core layer and the physical address space operation
> set, via patches 1 and 2, respectively.

Sashiko found no blocker for this series.  Sashiko sends its findings to damon@
mailing list [1], and I reply those if anything needs to be clarified.  Please
refer to those for details.

[1] https://lore.kernel.org/damon/


Thanks,
SJ

[...]

