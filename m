Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9E4B7606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 20:34:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e+1Ey/sV
Received: by kanga.kvack.org (Postfix)
	id 63B796B05B4; Tue, 15 Dec 2026 15:34:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 612FF6B05B5; Tue, 15 Dec 2026 15:34:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5288E6B05B7; Tue, 15 Dec 2026 15:34:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id C70536B05B4
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 15:34:47 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 4668C120273
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 20:34:47 +0000 (UTC)
X-FDA: 85547371014.02.2EA4560
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf16.hostedemail.com (Postfix) with ESMTP id 832A3180003
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 20:34:45 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="e+1Ey/sV";
	spf=pass (imf16.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797366885;
	b=gi4ghQp3qhYt5hu2JFkFuJLyl0DULAz4lhxbzOpl4KZab68cgTp4QTjGNqSc7i9EZNjzXO
	YQQyu6Fkl6AuDXmsMeMG6fd0nCPPTF5/5cmqoojR5H8ec/thFB2/R7kAu16dQV99AUdMLt
	AgLdn/St1aX5EsXmD+NNUXlhmj95RmU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797366885;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YAJxRDdXnKlfdfVQBgRfMDN0kdDRypPsaJfyxTqKoyQ=;
	b=Igo9f1F9FMaI9fwHQnz5FwTPX4kLaFLI6HcNJZn0Xyk9leqY61Z6KBFotKtaeMxmv7t9eS
	1F42PMQwUAq6X3B9VL1lDkyHnwqtMW763jztDa3vZC4RlHGNKFyHwmpVFPmfmHJNP5J1ah
	+XwbXlxLT5nh1tT4+DRhqvVhHS51P3I=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="e+1Ey/sV";
	spf=pass (imf16.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 011AE605D5;
	Tue, 15 Dec 2026 20:34:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D98F1F01564;
	Tue, 15 Dec 2026 20:34:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797366884;
	bh=YAJxRDdXnKlfdfVQBgRfMDN0kdDRypPsaJfyxTqKoyQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=e+1Ey/sV34hvo2lyiybORvXtRdFdgsj2DMvSi5cAx6SHE7HslgZc4GUJN+riA9vWB
	 nu9H7wP+e5Y+jExgeMjigHxNpfn9dWmYMtrNJJaK2pk+iYS4oQbPistzfH9a6ng6rx
	 KjpBi3RFULcZ0okNuljMfUSBEgrj91FKbDuja8aSJ3YBzz8BEy1BrT0cLbOX/dr3qw
	 NaMZxNOwx2sxhTqmWsKu5fcHZ5AHGZuLXHGY2C8A5nBOZU6Vt1xMDcU6Aiw4u7Ubdz
	 g252enzIRQocwdi7WFJmr7xYFGeXdWyfZvn2e4Oxq00GriVBwWTqBJJoMrBLPlE50Z
	 5j9W1t9k7MuEg==
Message-ID: <b2fe6f74-266d-42b6-9b9a-4b67a174d8ec@kernel.org>
Date: Tue, 15 Dec 2026 21:34:38 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/migrate: unqueue a freed THP before dropping it
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Chris Mason <mason@kernel.org>, Andrew Morton
 <akpm@linux-foundation.org>, linux-mm@kvack.org,
 Kairui Song <kasong@tencent.com>, Zi Yan <ziy@nvidia.com>,
 Yeoreum Yun <yeoreum.yun@arm.com>, Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 linux-kernel@vger.kernel.org
References: <20261215141331.35341-1-mason@kernel.org>
 <237b298f-c55a-4b28-b4c7-de532875fb77@kernel.org>
 <CAHk-=wi4OpR2ea+EsGz39t74w-MZctBrf_fFDj1pZW1yBskBOA@mail.gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <CAHk-=wi4OpR2ea+EsGz39t74w-MZctBrf_fFDj1pZW1yBskBOA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 832A3180003
X-Rspam-User:
X-Stat-Signature: wwf8aeezpnrusjct5ihipskz6978t4uh
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797366885-284440
X-HE-Meta: U2FsdGVkX19jFcti9TjXPMx/SAoytP13/vRr3aQJln3lHl1tqLqBlFLBvEnhesvbrFsr+9f6pSVge6VT3lDVjxN17V1D7fNeEmWN6kZkru8flg+eurRJt+4k7CKr4W1U/xojofhI4HUn+IpyRWT9UqdmXSEwPeNpwPxg6K1wvC5SIN/cPwKDA/cViA/hyundm3vcrU6yivWSMFitG3NDIY26Fu+79HX9mNvLVEbpATbkyIJNVnr4pkHjQicWvDQyo3hXJAeNSBgoIYdPwgEGpUkSmJuq0xp7jTpAk6QnYoBenyejuMpkEdHzY1Q8rL1Nzrt3nUDm/JfVXKQHgyCBcQwbmZOC1hBFV8v7dmuon+uBQSBq9/6UACUW7rbDw40WxjYxqrN8fFPu85YrBUvDAdZMCm84C9kkWgVo07XzESZ3fqjil3lM6C1egt8zkBMN0QAuTh8Ll5GrLjgXx0kMOZfnFGFe6DLPf3rSUd+kMjuWRGwkIjbvrJ1gK2UV+T7qg3CT7Fqy2W1d/UOkIsy0xuYUkR1LD0jMpPNFxGBuRD8fAtdcEL33AgdYqGpWx7NLv5xh4qENv/Ab4syGj+QdWFzH9z5EvEaDQlI3bAntz/3qlHU6uAOrwyYhsBhi7r4Ca7oraTd6FomxUA71eYF8NmxXONll+7dHf43Rly7UdZ3EzPMTaNh3Nab/a3ev3spi/c5jFytq9UsAdZCaTIgBzMLP4RoLJ1Yjn0Htiv4yH5VU2oPws8LKG/zjmKG0Q0JzTtX4iqIFqWHM32RLPA+aqgc+lVhSR6fLuEa6cPCKhXn1JNTV9ckcvRHDaCBy3T1HyM0lcPpnhE5qpoDxOH7xfpCpHxDG1Wh8l1eGex+l9+4vGyZBD3YXLmDdI1d5frZGeNl+AUK41tJcoHAo3YxHyhEVjMctC6ZUYvbrndV7YBWzIS5phnuaigCYUMMSCW6MqRcOq4V2VoGqNMoZJnn
 CwuWTMRl
 LOGgoWqSixq+08u2d5Wxd6vwLU/E7rspxa9EQHetERy301fe4w/2P01GY/oXWs2T4g0LXlr51J6DC0p7fVr0oQN1HqRrKHp0E3CnZ6uvP31ADoVsfA5GwkVHUYpuNgHkvXMI0rBilChpZaVORTHdZ4Z2hXwyYn0ZcF8xLh4mCDOJ5HleDY1mnvJTRaEhGEwqRz3en6YTzSbHeK0ZPNhTdgoJD6JSaN2FYdnKaQOcbro/l8wEZLmMlnDUJ3Fz3hvLlzHuIS6blhcsLDtoIDnSqHOtolt4ONW/TY2i9W0wnzkCcVc7Vofpr0L+gIJ0K4cSuk5+vwk1WxRBymfqWlCDdaEVW3vV1TNh8ot6yGU7goYTDCNWr30lRDyqqVm2WJXIsBRGvtGDG11L4jO2ZbHyP/TZlgbZTUrv5xtempbq9+BHPMPtSZ6zCH0blhD/xoNtB3xMZP+yhg7o7v8QSaXdvaOpX50eXyOVNGVD2BIGXeBT7kO+l54nPckOxHgyuCCYtZpG1tSf82WR0Y8KBBFjW6SZBW+vRS3WcA5FQ/Aqnc6IGc+2cAOodrg2SAAvM4oQiNvh/R0OHV+yS6MIKXDapoU/UGnePpAW1NTnr
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 21:16, Linus Torvalds wrote:
> On Tue, 15 Dec 2026 at 11:02, David Hildenbrand (Arm) <david@kernel.org> wrote:
>>
>> Okay, that's would be a 7.4 fix .... we're quite late and the fix need a proper
>> thought.
> 
> Well, if the oops is reproducible, and there's a simple patch with a
> fix, the answer seems obvious: apply the fix.

Not that one, too shaky.

We have two other alternatives in the meantime.

I tend to prefer my simpler fix (don't split something that is getting freed
already, doesn't make any sense to split in that case):

https://lore.kernel.org/r/77eecaa6-1a67-4f0f-a738-3566164415cd@kernel.org

Seems to restore the 7.3 behavior,

As an alternative, the reworked original fix by Zi:

https://lore.kernel.org/r/DNLJMN2IQUJY.YZ0WJGJ504VY@nvidia.com

> 
> Sure, the fix may want an improved fix later, but right now we seem to
> have two options: revert the thing that caused the problem, or apply
> the known patch now.
> 
> That patch doesn't look disgusting. Or rather, no more disgusting than
> the migration code in general. The amount of random ad-hoc list
> manipulation in the migration code is clearly a problem. That code is
> inscrutable.
> 
> That said, looking at this code, I also hate that
> "list_del(&folio->lru)" pattern here.
> 
> Yes, it's on a local list, but when you use just "list_del()" that
> doesn't re-initialize the list pointers, I feel you should immediately
> either
> 
>  (a) put it on some other list
> 
>  (b) free it
> 
>  (c) explicitly mark it as being in a state where the list entry is
> not valid any more
> 
> not leave it around with bad list state randomly and depend on the
> list poisoning.
> 
> The other places in this code do something _proper_ with the LRU entry, eg
> 
>         list_move_tail(&folio->lru, &pending_folios);
> 
> or
> 
>         list_move_tail(&folio->lru, &unmap_folios);
> 
> but this place just removes it from the list and leaves the lru list as garbage.
> 
> And no, I don't think that's the reason for the bug, I'm just pointing
> out that this is an ugly pattern wrt the folio lru list in general.
> Other places do that same thing too - the LRU list is defined by the
> head and defined by the state of the folio (I realize it's a union
> with other uses), but I have to say that it also makes the code really
> really hard to read and probably more fragile as a result.
> 
> IOW, I wish we didn't do those random "naked" list_del() cases at all,
> and that it would be a much more explicit "this turns the folio
> unevictable, and as part of that it removes it from the lru and sets
> the mlock count". Because looking at that patch, and looking at the
> explanation for it and the code around it, I'm going "yeah, that's
> clear as mud".
> 
> So *regardless* of how we do this, can we turn that "list_del()" into
> a "list_del_init()"?
> 
> Because no, I don't think that "but we got an informative oops because
> of the LIST_POISON by list_del()" is really much of a real upside.  I
> think we'd be much better off if we had stricter rules for the LRU
> entry, not "oh, it's not on a list so if you get it wrong you'll get
> an oops".
> 
> Would using a ldu_del_init() in this case have just made it all work?

I'm afraid no. Looks like this will cause other problems later when we put an
LRU folio onto a stale list. I think we'd mess up the LRU counters later ...

-- 
Cheers,

David

