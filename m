Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 18335606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 17:02:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NCb5Z0Je
Received: by kanga.kvack.org (Postfix)
	id D239F6B00EF; Thu, 24 Dec 2026 12:02:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CD38E6B05B0; Thu, 24 Dec 2026 12:02:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BE9736B05B2; Thu, 24 Dec 2026 12:02:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 921F56B00EF
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 12:02:46 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id D9B3640BEE
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 17:02:45 +0000 (UTC)
X-FDA: 85579495890.29.2E07AC5
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id 32CD980016
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 17:02:44 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NCb5Z0Je;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798131764;
	b=mG6jUrQJgKm4cJxU165c4Ha8GZPKYA3Lexckp1aHtdR8hHifMGcoXD17yEde1GPFQDWe5r
	sW7TRT8ZdcjOgiEzIuYuUC1PXt46NvTyTMj4e1zTpDtPAnBlGzVOJE5DZ5+hT3ah4Z3gen
	uXI+ThjJhLi9Rxyf5n2K4qPU6HDZCnY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798131764;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VQ41CSI+Zt8IJFvZp/066exV5zekMAsrOqS3eq6PWuE=;
	b=5H3r1UNwAAz6Aia1mXiYJ89vEg6enKCmxccQqBXFI0fBd8b+bdVZWGdIKH7lw6bpY26Heo
	jbXKVmDRycOgbTYX/4vv81VofZ4yn+D6Mlwr+AeyqUoRZdSZXc+AtzVJ72nJdvmhiLuTTC
	9n2xt6OHBLri6hqJK1XWzxpLonNUf5I=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NCb5Z0Je;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6BC55430AB;
	Thu, 24 Dec 2026 17:02:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 592A41F000D9;
	Thu, 24 Dec 2026 17:02:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798131763;
	bh=VQ41CSI+Zt8IJFvZp/066exV5zekMAsrOqS3eq6PWuE=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=NCb5Z0Jep1zbauUn1hCfoOQ54RuZ/HPEYXjCejTTwOFFrd3mKihQJ0TpzBHk6d7nN
	 w42m63JSlfufH3RkRHKw5oA0PvM2LwDxNSpq68/WScJzTWbo1ndKQlYMko76A6vueV
	 1QP5ZpITa63aii7KqvCUDnZs7SRht6/yJys6A6hDpd9i/XBkvnmyTGmSCkPvWRjewk
	 m9cSzpnDf4TMtoJ4Oz42ih9zaUWr+IcQ41/2CJw3IUsA2UW+OvW/GnEQKl+RQ/BstL
	 9FB2erq94Jpx+UqHx8cDHqS7n63dB4yF49Q9FVqThMv++M6aQoH80QcEnKA8I0VEbn
	 dPjR7+nKugoqw==
From: Lorenzo Stoakes <ljs@kernel.org>
To: "Liam R. Howlett" <liam@infradead.org>, 
 Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 David Hildenbrand <david@kernel.org>, Jann Horn <jannh@google.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Gregory Price <gourry@gourry.net>, "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: linux-mm@kvack.org, Manas <manas@hacktron.ai>, stable@vger.kernel.org
In-Reply-To: <20261218-fix-dup-mmap-pgoff-v2-1-1f9e0e4284a8@kernel.org>
References: <20261218-fix-dup-mmap-pgoff-v2-1-1f9e0e4284a8@kernel.org>
Subject: Re: [PATCH v2] mm/mmap: reset page offsets of MADV_WIPEONFORK VMAs
 on fork
Message-Id: <179813176004.757838.1057654629190181993.b4-ty@kernel.org>
Date: Thu, 24 Dec 2026 17:02:40 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.3
X-Stat-Signature: ac75fkauaih96pnqxdfzjrpm575qpphs
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 32CD980016
X-Rspamd-Server: rspam07
X-HE-Tag: 1798131764-794184
X-HE-Meta: U2FsdGVkX18x0600W9JHAkUWnvZphNi62zSGx/Gmt5CcvQFih6opIh4YObW0xinoXXDcmkZ25oMjXc7iNwRIT1eYwBz/+muuEQQwqcxum8dsqCH5JLoFeiaz1jukcRV1OCXwXcjnUhfZknHF+edScJ9RBzgCMwIIwp4wA/8zLpmXB5WJk5vJqD9MdvWVUrNHk/1kbTdUnETFnpMvUvjNgOYafACAlrI91CBMufRNhTQkZ/xXvzM8utsw6ONzn6BFGxjdpRdx9ijS6OvhpEkBYjyx91YUdy9KcfiEJfh/eVy9eLN3ddfO47ThLIeA1p/kzQv5Xe3/Ryy1KjEc9rJ0cmjpZmkk9TXPPlkfdGB95A5WD8r2iBY0pwAh3QAdlWea6sdLQYXpBvAMA8KJ9DSw/+Qfa56GybyBgg+iVTCTNBROcR4ia86Ipsgp+SsbW5j8bcjMIjtT28Suiq8y2aFnQo8NlIQg4LO38OETaxevZkI7BvaMtyvGBf6mUDuAWAlEbbOI7swRtrcgfD07MV07yOcKdsMZCRVRtiargGP9MXgBA8U+NGPduTBXB/MHfiGXEGMf063J7xDEmZz33yU/d7zZ4HjwOGz11IP4cV+0y4oZ/FU2yjL2V7kfdJhB8dmJtSCEVkHcXePvLVBfAO4e1r5l00+AofoXP/tDEiVqvOpGmBok9f4oQ+Efy+T4XVQ+L01reWrRxCRogYsgU5lODwIqr7zgqHA6z0QpbOR8uAzBxUyBn6KNzGqev/6hUbMdtmV+OzzVW/bQbaibhbM70FzPJeqcTdoAmTR2B8R3qF6+LC5putersaIrINPMPoQwWA1xM8+t1Jg8XJpSkLqBJJ+zIFytu93oHj2M1+3BTgCt1Xu213sJGL415MJI23ahbCzmXUDZS7MrJZl2A8JQ4KMTCNwOhajzSAannxZ0zAWExsYSmrnQ+/+VZmh7vff2yY0PCKlBAgK69BxiPKX
 41H551sy
 bzZetAHCEqfIyZsrHKN1GaJDO+sNRmDqa6WNWQ3jUQwQXFHVXV2Q6VLXdEryUt4Ow0tFQ5s+IaZO0gY7xG3oHg3edWrbBil3zqmRuD7gWAU+m95n5WLzbJoZVuxW7C7F/xMatVlMOXJTh+GmJ7fV3y/N93JUcATt8R1CSkNfOraW9kDNlcbjihW8GSd4BuQKBSV0eJfELUUvFLhDTKj3ihj6gQ5LXOXjs4eUvVN+6VF1pYriQvLwLf1hFI9vLfYp7WaCeWaQRt8paE7YFJJAwarNHRmzy0nMGlZ+ViPalyCujm5Akhdtos1Jf6mDmsJSrPhZS0lnMdIPxgENuXZLKBmd+R1z9Tj0eMKbWp0rgay2Wfave2kxb41h5tsA5U2Kknl49g1ha8EKWmTlDxvfg86fGT2lc+64LWRwk8zU5DZ+8q6vmU5YyOAcvcHkCyLqtRpV15S4rZ7w/QtfzTIvOPLTQSzkwA354XerDjPSA9gqlj4HYODyeXdRQRPrqJtkqKrIFQWL115crAxc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 18 Dec 2026 11:25:24 +0000, Lorenzo Stoakes (ARM) wrote:
> On fork, dup_mmap() clears the anon rmap of a MADV_WIPEONFORK VMA in the
> child, leaving it unfaulted, but retains the parent's page offsets.
> 
> If the parent VMA was faulted in and then mremap()'d, this violates the
> invariant that an unfaulted anonymous VMA has page offset equal to
> vma->vm_start >> PAGE_SHIFT, triggering the assert in assert_sane_pgoff()
> should the child VMA subsequently be split.
> 
> [...]

Applied to mm/vma.git (for-next-fixes), thanks!

[1/1] mm/mmap: reset page offsets of MADV_WIPEONFORK VMAs on fork
      https://git.kernel.org/mm/vma/c/2ee154cee442

Cheers,
--
Lorenzo Stoakes (ARM) <ljs@kernel.org>


