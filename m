Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 93A96606A327
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 23:13:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UNqwtDdK
Received: by kanga.kvack.org (Postfix)
	id 86BEA6B05B3; Mon, 14 Dec 2026 18:13:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 81BB96B05C6; Mon, 14 Dec 2026 18:13:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 74C416B05BF; Mon, 14 Dec 2026 18:13:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E71776B05C6
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:13:41 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 6E8611A06A5
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 23:13:41 +0000 (UTC)
X-FDA: 85544142642.13.8048312
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf24.hostedemail.com (Postfix) with ESMTP id D4ED5180012
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 23:13:39 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UNqwtDdK;
	spf=pass (imf24.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797290020;
	b=pvSpYxilCqt/I6/D5F/Ap8s8MbQUPy5x73F6iuF5d5gJonygMkWyH1kQBH2kD2tHq1KN9M
	hIdPnp2CQu7/b27TFmvVEERMwb97I7oNo8TkGeCrt0opsMdHD/6oY/bVfpp8khsKmGl5ql
	zY1UIc/gpw2v6lTLceTa6hNICElb4ZE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797290020;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=new7Mr5YlLaFZi48RPU7NlyX6E3kpaBUhSgo6+ARIxc=;
	b=cWMCL0c4zxakPO4g7eZPeZDlnPPrQMnO/Kv39gmRyXyS/vhq/TzcOpwjrHb/h+1i3iMKB0
	YsE2YASXwFFtCybAoXveF0OFCOP/zQYBmog+Rsbuu9h5naznnB/ZXs8dq5+uxriNZebAPz
	Yko9NIx2BVWUuidBOG7sIa/uKJ4mE88=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UNqwtDdK;
	spf=pass (imf24.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0B936445D3;
	Mon, 14 Dec 2026 23:13:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D6081F01564;
	Mon, 14 Dec 2026 23:13:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797290018;
	bh=new7Mr5YlLaFZi48RPU7NlyX6E3kpaBUhSgo6+ARIxc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UNqwtDdKvlziZtfcJhB6yRLEd512Jc0vneHiCfDFK4e0mUI6sOcHp4xml7/EOPYaj
	 cw+Z7SKDFXverGJ7eNJOrsqSM668GbKwsJnf379wNFlCd/AbWyfY3EC2S3lYyhxBZW
	 pe5upU9WOpKarOgMZ1urkbE4GjfmdS/yDYUx6gawskOCHz9nlNt7iJianfakXqva2u
	 /YXXXPvU/dhEJxrl6jGMTPHa6sbMJp5TBI19rWIJMHE5HID0Ol9pOdKd/OaZgQkjwS
	 VxcohWalCW9rFAKVThRHMsZHG9I4wUnCpuIPzJPfcBI+4FGS3Pxs3VRd+7biVxgS8m
	 Y1XZeHOwdmtTw==
Date: Tue, 15 Dec 2026 00:13:32 +0100
From: Christian Brauner <brauner@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Jan Kara <jack@suse.cz>, 
	linux-fsdevel@vger.kernel.org, Josef Bacik <josef@toxicpanda.com>, 
	Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org, Thomas Gleixner <tglx@kernel.org>, 
	x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, 
	David Hildenbrand <david@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, bpf@vger.kernel.org
Subject: Re: [PATCH RFC 00/10] lockdep: don't allow page faults under marked
 locks
Message-ID: <20261215-viermal-tonfolgen-wertbrief-c74089a9b28a@brauner>
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
 <CAHk-=wiQFc7A=Eyzr0Ua82mPoDkdvh=j_PwbXp1dy+45NpUixg@mail.gmail.com>
 <20261214-relikt-mahlt-entzug-3b9aa0297eaf@brauner>
 <CAHk-=whAPMSs+1E=q4YWuek9JNNgh-ECNT3uV_dve9BuKetqaA@mail.gmail.com>
 <20261214-privat-gepard-beunruhigen-2b625f5924da@brauner>
 <CAHk-=whxFoJnzA8hTBxYnJ6DAQFz65JjunYQQe1r-rCTyJQzcg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <CAHk-=whxFoJnzA8hTBxYnJ6DAQFz65JjunYQQe1r-rCTyJQzcg@mail.gmail.com>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: D4ED5180012
X-Rspam-User:
X-Stat-Signature: m4qdoxcwotjjrkj3zc1mdqn5ktt17ch5
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797290019-24236
X-HE-Meta: U2FsdGVkX18yfjcoAVX8U71ngdXpnhtN/rCnM+07CdINbdEuv5ApQM/ZGRR0hR1HFuQFCboAhlT1QVY03cn+TsLa06yjJytxqdPaw/VDJmrc7G6CfCS6id1LPc6hT9eD+Y/IT+tcXRsP1gp/WGoFQQSveWG0wjtcHLtkI1GaDqsOQaM+ev527dDcP3Ia/ru9o7okKHfMaGIvZO5K7PeRLbQjj49d/MDRK4FFuwtc4u+UQNOUyQcmsrKwHM2iJCCaeIbmDQ/09B2sPzcb1ar1w5dH6hIneFyaToHFxrF/aFSPeqwZNgTT72018s4SLR6bZJRwkJIHNLS5fy0QHmFy+SzO7AzGkNoPXgF4HNUzRcwun3u8jStV+lAVpAorf6LIV56WCfiFOlqG3LTQnKecjWzObFA3DUY3NSjXuF0ZVRDwraOc1cfNvj5s7GAJTKl4LF+ydfX5FTiUo4ZGEXBTJScqAk8WBU5EPUd793dQqZ8bSb2oLnUM3Io0YomP52gyvFQY/12nN1+/G1felNlv8DqxUC5R9KZ+HD0FGpjnnrVw79tKPZ5zyx8nKGX2kxdVb9RW4ZKSFirAGJXLtNkdvhBh6v3Ax+a6De6npdYQIe2HbExNUKtNhygBqHhlDdP9iW9bNMmK/8dL5oKQyZuxtDTfe9VrbDo9TxwW30SGMuFYbNpjPom6junjUZRFiwlfGPMNfo9jKle/1N5wxF5xsp1Ed+udx6akDa5fRl8iZ7Sl/9YK5J83G9m1ZW8yG11fbV6JDRKxw9axrU3gbAHg/PoDYPF2e05gIVkwP9wO16FLfwCXapFE8B03kzqPLw8O0zlTZbJ1jAvOpfF04p+PkeddBXRy8b6dKoZnZ9arK83v6Wkh3xNj3S6a7qCOHFzP8cumA67fAifejTDs8sbi0ILvVlAwVKuRB/jTrUr0b3a7TQ34fOuxinwST9bxFSdqBGQ3sm+UfswIzAMXCTz
 71EZXASi
 WJ4gdiB9tKvYt4ZToVID5c4MxbPxGHRGzben0a73PBxv3pN6/TZjbxGYDWX+90yCz0ytWgeLf3p+b1KXQ7KU/Hp4K6X/V38D2gqu4fMGn4QWq0VZRMvWSwtm4i7R/D1lekS5Dj0jUDyasUzanBxJzuvwFBNRSFTcWwS0F/6LADMcIf1VaI5jpePPMxXVoHnxlkyjAHT3gb4TIwaleaWTo8xVsYOkJE9m+UJIn1I+zr8XnTJBRiMavU+tamUSRjnU5Utg4/KWtahSQhw5B6l4+y1ciCXG8x0vknUY6g4Cujc78ibHd97vq1FKWc/DNjEl6kPk290rgMj6avFcWYC7IPcZpWl5N21T+9pOaYSZD4YCKI9QmNCQY9+p9hftiTAF+EC7/Fm6O4MdwznGmMORRPVv8PIKBHeACFPCCqamQzsYr1tOdsSYZeuQAEuUJaTvOvkEWJiFtiOPVuI7wTLpjEMaA94jinsJBlTlG1yRo1/i7n3jXW5ElkppZ2N9hOXjEjx3XjYN2JaWAGX8IRuhSKdoEfxily2pWpQnXQEKG6Y/+jN0bH5EazM/aI/LjjNr1m54qlUNhidbe7YmNhVCFHCWsLUjGo+o6zdTG3QsUL0rSLW4qYqbdrf0Mt2M1WPaQdHKk
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 03:08:56PM -0800, Linus Torvalds wrote:
> Look what it also points out based on reading your notes:
> 
>  - exec_update_lock: proc_ns_readlink() copies the name out with
> readlink_copy() while holding the target's exec_update_lock. name[] is
> already a stack buffer, so the fix is to move one line after
> up_read(). Christian's planned lockdep marking of this lock would

I already fixed that. This is part of my ongoing big exec_update_lock
rework in https://patch.msgid.link/20261209-work-exec-update_lock-v3-0-c581732d7247@kernel.org
You're Cced there as well afaict. In any case, after my pull request for
v7.5 land and the exec_update_lock work linked above lands for v7.6
nothing holds exec_update_lock over anything anymore that involves page
faults or other unbounded fs work such as closing or revalidation of
files. I can also pick it for v7.6 up to you.

