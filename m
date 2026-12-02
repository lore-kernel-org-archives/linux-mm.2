Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3F52A606A337
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 16:10:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AakGL98x
Received: by kanga.kvack.org (Postfix)
	id 591DD6B05B7; Wed,  2 Dec 2026 11:10:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 541B66B0630; Wed,  2 Dec 2026 11:10:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 409AC6B05D0; Wed,  2 Dec 2026 11:10:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 20F6B6B0668
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 11:10:56 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 27B001C3A66
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:10:54 +0000 (UTC)
X-FDA: 85499531628.09.591081E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id 625FE20011
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:10:52 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AakGL98x;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of chleroy@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=chleroy@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796227852;
	b=kwZ9B7La99ENzYLUk7bzhO/39OYZYz/5VcK+vdizJa0Yp4B9MSwVltsNggYMDZj+pSlEgG
	TcyRwEZj72IcUIh4eBuSql8pRSwjiIsSVeX7CDkKldzMekM5G7kWrqKpHSYi0Qdka17nb1
	fwmbzzfrAl3J2bTRPOOGpER15rkDhLc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796227852;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=oiaL6pDTrrdUeXMPpKwh0B6lc3q5B4pebz/X3ZBBRKs=;
	b=Zh8uTYmBoJ2Vk/HMu/M8ZOoOT3ehA1HK+X7ehGKjfWBXfAOVS7HmnsZQP3hm+WNmVhE/6v
	BUpfwHIz6v3uJEVdgR2zwSyNhrswhOr8N99jOIsiAiS/5B46SH3n/i8puIQRMfca/2ViAC
	Tq01PzdY8h3FpWAHlE7If1RZ3Ln0A5Q=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AakGL98x;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of chleroy@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=chleroy@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B758A4137F;
	Wed,  2 Dec 2026 16:10:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 049141F00893;
	Wed,  2 Dec 2026 16:10:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796227850;
	bh=oiaL6pDTrrdUeXMPpKwh0B6lc3q5B4pebz/X3ZBBRKs=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=AakGL98xGF+w8QmFS+Vzqx3f1MWVJL7/57i5OwfJf3AOEUtKo3uB4YRNHaDJzcr2J
	 aOGIpEvGWh86ARzXOuyPgqqKS11Mf6KMZekxzTxaGn/fOdq0Q+Ih/rTrnG47Am4wBX
	 0eneGi739ZCMEW8U8Cb+z5Bvlr0Mq11UO42YO1OGOw4WlEQf2J1wzHohwuIoPQIWBM
	 ZXFsKCcsCcnKszguiL+TXSHsVsUwKKGI8X6NVlCy86hkx+fbfOIbuDhsQxk9bosUEY
	 bZpqMH+qaNAW/N8BrJloLyNf/9ORZlsi0usjazJFLukdFUIENgofy0Y7vfha68ryWg
	 imS2TwC4/Yaiw==
Message-ID: <aefad044-af59-4c91-8b38-89237392ef64@kernel.org>
Date: Wed, 2 Dec 2026 17:10:38 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 12/12] uaccess: Refuse and warn on unchecked user
 accesses without an mm
To: James Houghton <jthoughton@google.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Alexander Viro <viro@zeniv.linux.org.uk>, Arnd Bergmann <arnd@arndb.de>
Cc: Sean Christopherson <seanjc@google.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Jim Mattson <jmattson@google.com>,
 Jens Axboe <axboe@kernel.dk>, David Hildenbrand <david@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 x86@kernel.org, Catalin Marinas <catalin.marinas@arm.com>,
 Will Deacon <will@kernel.org>, Paul Walmsley <pjw@kernel.org>,
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
 Madhavan Srinivasan <maddy@linux.ibm.com>, Chris Zankel <chris@zankel.net>,
 Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>,
 Simon Schuster <schuster.simon@siemens-energy.com>,
 David Sterba <dsterba@suse.com>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>,
 Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>,
 Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>,
 Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Steven Rostedt <rostedt@goodmis.org>,
 Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org,
 linux-arch@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org,
 bpf@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-riscv@lists.infradead.org, linuxppc-dev@lists.ozlabs.org,
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org
References: <20261202023920.595207-1-jthoughton@google.com>
 <20261202023920.595207-13-jthoughton@google.com>
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <20261202023920.595207-13-jthoughton@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: 625FE20011
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: zx95erzpjuszmbmazj8p173dbrcbuhew
X-HE-Tag: 1796227852-362323
X-HE-Meta: U2FsdGVkX1+VyviF4ujKZLGQwWsKZCdI8s/36pNQ3fgvWHj+AsOlSOufFH8EuQu4Sv2ptqpevN+klml4ZVSAXXPTa5akRGRijVemXeEaQTQl5SJBWqoONamdzLrQ0g9jytI1EytvC14k4KmLE/Q62urNnrfuTDq24ZexY8H752LNjMYS2JHRVgdy07s/30OcOfL3HuUjvjVFuScUc5rUU3xhyod5tRZeRDLkbe4xuujrqeNsHqRwqR5dpXUuyIwtI7KejL+08S17KFG2vigTgJt94DKNJRfLwMkooyLUxhdBXjrjzJkgxIWXJv136jSC3G+hKLfgYzo/COtLBsJZEPRwJifKMox1MZdADtZ6DtvB7C7cj8n0/6wGMXKWjnDNVdVDYrlSqYArquW1I/1c0pKgt8IfbII0FIcRa13VVbW3qWQPShVLpIOvHxsAw/E8Ul8DJUc23wVYkjMJ69cB3JUNOen8x5oq4JygmXtz06KY6G/A2ISkJC49jMhTCY7w5ZL8dMoYapR1L96rNGnaAxBjfwefW+xstEpDMQdA4zoT0O4uaKYmmmrn56IN8BOioM3Wm+aHzsjtIXl6PDY8WIbKgbgy+pk93dYsDv4mp4o1M1p4LhGJOPeNcHn3UlA4qXQAFC2C4/z1rR86htccnxJ9838GJhcoihC7Q5EvkgWOBriXu/M/I7kKrba3vrwRcSYH5GQ9GHqOM8BVZG16XPbk8mdDWBPhCy8q/JmTCf6AVF2WH/eQwwGpLsMdedwum5DXUweYuBZV745tyLYSok++e4ABF2oMTKy2LVnFzWQu56Q9Lpxj1DV+U1tyL5Sl0QNszvjfzZ2Wq/ZVsaD9HyeJPeaz3uom2wEkBT+c1lDOZuCn/djhQafEZ86DpQ3ImST3qPks1GMddEk34gIVn7yxqxKrTC6I0cpG7BnEBlZpndOo4ZzY1ys3GMzlPeKjT5tk6PP02srBz98Blg5
 S5EMKaDD
 6DAFnFV29kVrzYfoj9+p04Jw69StZyXU49p1W/ttayZnvQDNETHAcIKd//dSRBSR4vs9jmkS68li6keE5icd3FBnS2vvAaIJibyvp/7j1UXClAkWfNpHCrCQHr4dJ6amM3pDPWPEjnxw/kIwCd94YQN55+EfkxK/wsRjPLNDsyPtOAhUyiEF0cqzPeB4+2g+uySSc02qkcTqw1rzVOjFuqMThKRMZ1OKtxYVuxg0dm7MiY4Td+07VvH+HHSaDSWzKXCYagANbrT/WzgZmrhXC0JYyKl8+L5Y5lXxuo0RSn5ZEg9Gd2kPLn/hYMoSwVbSM8QM9leisjjjtLwaGo4s+hEh0ZERDbk7un524S7U28u8F0B1raNMjx/uGCvKQd/H885agkJSj7/42ef4ZOBhZLPey+GPNMAVAPqUreEK4A57EZbaK7yFQPrMAme3iD96eB7pbVOhGFeXLIEm7bd651egbKkrj6BUITJfqZ1Bzf3ZTlvTzghDp/9BjGr4VThet4pDU
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



Le 02/12/2026 à 03:39, James Houghton a écrit :
> __copy_{from,to}_user() and __copy_{from,to}_user_inatomic() don't call
> access_ok(): they rely on the caller having called it earlier. That
> earlier check may have happened in a different context, e.g. KVM checks
> a guest's memory slots when they are set up, and then accesses them
> through __copy_{from,to}_user() from whichever task happens to run the
> vCPU, or to tear down the VM. So the check in access_ok() doesn't cover
> these accesses.
> 
> Add uaccess_should_fail(), which combines the NULL current->mm check
> with the existing should_fail_usercopy() fault injection, and use it in
> place of should_fail_usercopy() in __copy_{from,to}_user() and
> __copy_to_user_inatomic(). __copy_from_user_inatomic() never called
> should_fail_usercopy(), so only add the NULL mm check there, rather than
> start injecting failures that some of its callers don't expect, e.g.
> __wp_page_copy_user() warns if the copy fails twice.
> 

Instead, shouldn't we try to get rid of this unchecked user accesses 
completely ? Linus started already to try and get rid of __get_user() 
and __put_user() completely. Shouldn't we continue in that direction ?

Christophe

