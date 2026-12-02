Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BF984606A33D
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 15:05:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ONb3FUWH
Received: by kanga.kvack.org (Postfix)
	id E268E6B0634; Wed,  2 Dec 2026 10:05:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DFDCB6B0638; Wed,  2 Dec 2026 10:05:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D13EB6B063A; Wed,  2 Dec 2026 10:05:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B46C56B0634
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:05:13 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id CF3FB1A038E
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:05:11 +0000 (UTC)
X-FDA: 85499366022.11.3284D33
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf04.hostedemail.com (Postfix) with ESMTP id 0C72740009
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:05:09 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ONb3FUWH;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of chleroy@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=chleroy@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796223910;
	b=Q/3mIQZwGKQshkSYv9ahF/xcytzA5ZATmqG/Eyq+FzXVVVcLybfa0B0iesWOiMiF90st64
	jfaF8/brstExpIiJCKhDkrQ8BhhoTgXip7h33SfKsW06WtosIUR7niKEBlBIHVF0x32K/D
	DWGlAWpwpAio/j1zdIPqCZMn3IqP0bU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796223910;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MwioD7d0fAzPxxW2/QIGQhUJm38wJXEosronTT0s9iM=;
	b=bdw890JM3e3WLQ+Hi+c4fOXAcyOJ5inJH57H0RQE5QAnUR4caLAONjsSIyb7tImeZgKGUV
	z1C0ucAsZ4LFbXw7X31R6aTfJdkSbuEN/2rJ/ZUtLRxE3NaGlslVnnEuyAS9Y9Ph3Q3l4S
	fEsq0goxGGNQH71fVE+OBLMYkWfMjQ4=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ONb3FUWH;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of chleroy@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=chleroy@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 40B9E40DDC;
	Wed,  2 Dec 2026 15:05:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3500E1F00893;
	Wed,  2 Dec 2026 15:04:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796223908;
	bh=MwioD7d0fAzPxxW2/QIGQhUJm38wJXEosronTT0s9iM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ONb3FUWH1jNxbULVFXZZD0cPgZkB3i5SuLU4tuJbXOyZcyGtTCoZxH7B3oMko7XN3
	 qVbnU0GaRJCRZh9JPXaB9meD1FskBdu83q5U1pqdw6wCqOMVEo9lrBOW9ieXNXO5Me
	 L50d2useofWwNM86rgRBj7jRlLkJMgLDZZI98gTCCXMPsHIfyP8iB/einvP189GH2o
	 jtPthSWxZ3ehqd+kgh2un8Yg8syyakoEQedxofMv5nXULF0scZ1ZtcCne3yHstdEU+
	 f4Ijph3l981X+zKFqK8tHVX7s2n72xWHAtI9mdnEsES5a0BjQCxvNi7cRqDHQqcK6B
	 C9CH8qfeFPP+g==
Message-ID: <ee6d6795-0966-4349-b982-76c10f6b94d6@kernel.org>
Date: Wed, 2 Dec 2026 16:04:50 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 00/12] uaccess: Refuse and warn on user accesses when
 current->mm is NULL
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
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <20261202023920.595207-1-jthoughton@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 33zjbz67fcexswezwthq47t11zi7ogdr
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 0C72740009
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796223909-685534
X-HE-Meta: U2FsdGVkX1+MzRMwt8j9ffOVne0E/ama8rzFh2J6wHXJPXGlBGHhYlz/fisUIcrffkUAMOm6WviSp6nfbN0ypN+kIpN68oSjjQMd5HrzkY7AKTd3YGBflhuZZ5nBFgtKqVksAge/woK4LCUEzB++UcHdr9rGBJoTmULeG44YuxT94BeNFjdXyYzOQH6xC2oJsZXG7tard/csEMOTqBymcPW9UxAs3MgAfZpsEq5qRvE6LyrtMse2IsMJknwCevOb0tfOn42h8ZnO4RVP3FPi8XCkMxUTyNZCPHVoN1BIjwIg1zpmlrenwDtQsKjgKSHjrhHC6NJh4k4B4YDH/oOKIiGtE8/AqxvWVQXGwII5sNSJVdekuXY7F2RnO4j0f3Z9hH44AZfo0crw90G7DEHChuZse92v1VoBEHQvoviovggQxA0HdX3D+prgMeNJxQqgepaoxa6bYF7Fl3HZp1UmMH1ghQW9j3zhUGrTWpfUw7qscKBblOcFe38RZ5h/s2+Urcy1NrnYD02Sqhz6RrFu56/hG6nMvKCFAIKTbRhP3VTKj7X88r4QVIZYSJUb0rm/0zvHi/+pkeN4icyNgAYdXHU9RN+mB/0GK5avcFK7U6hTM6+h1gofCLlMxX32F5WBl8LHKr38DDPq2Mo3gzzcJ1sPGAk5SwdffZXpIsWuJ7U7VGsDor6EuQCM+wGihThmQn3UV3pxjdFDigLmI72MRU+Vr+q8wgqUVKWgqOFciJHBOZsvT+/7U0Xy+IfjVfb8gqtqXrXR8ngd451EVgpevcxmA1ZqPcYFchqPxBcVoBun4rWGIngV8qn3RvtykdVmw3hTiKhuLSlO3R4Mfc+Z1wi2mjrmVmc9Qnx7f7NZvXrxDjCC/ax9K9xKvMQhmn58YGX1MeNbr54Gp3+G2MUNvP6TfO2CJgeaq12Vj8O/p2sAz+ZkYjj9LIWtjFvSN/xVOETumWQDvQENWWNPs1N
 CbaAOsDy
 mzYhNXiTFtsa/OHZpW2cSoRiVVoVTYW1YoHo+Ib7uMaOhYkCvFV/Gw49HcLbb/4Y4vhK9gkyCDVtiGN5BpyypNRwO6Ls76vvXkQKzUzei4botPnbwANCGhCDxnXY1I4FejTDxWzzAcUFosBbk9xh+EEeUph2kHtK+Mmni1IB7C+ceIh3aKX60fKI86N7nvnyFeUzoEhvDOKBFg5pY3ST0RX2ya+FvkrIFsMba96Zd+buO2EOS6WL75Ghx2U5arV5B2tA0XDnBV6kVks6H9sgvjfD/3BQMASijlzosjazAKlVR+IzI8/Jn/0bypSrH1pkMQJDNja0YwU3CXv6M+MKtekP+DYvBrL16yXgUESM1EimCyNeZvOF4m6al+5xYh8qSe9BhsTLUo249CbNdQGEsZthoacOn3t0wHN0FIJ98mL5hh8dou1QJDmTdtT1j3qFjePZkt6OmauXttB/u3NqkKhZS7iK98fzQRJnCeRkSLeFg/GjwMGCdYOXCKdhQCZ8AUbau
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi James,

Le 02/12/2026 à 03:39, James Houghton a écrit :
> Hi everyone,
> 
> This series comes out of a set of bugs that were found in KVM where the
> kernel can sometimes write to a random process's user memory[1]. Sean's
> KVM fixes for those have since been merged, e.g. commit 2520694e6048
> ("KVM: Reject user accesses to guest memory if current->mm != kvm->mm").
> They are still required with this series, as they also handle the case
> where the VM is destroyed from another process, which this series can't
> detect.
> 
> We hit one of the KVM bugs in production, and it was challenging to
> debug. This series makes such bugs, where the kernel is doing uaccess
> without an mm, much more obvious.
> 
> The beginning of this series includes fixes for similar bugs found
> through static analysis with Claude Opus 5.5.
> 
> The main change in v2 is where the new check lives. Following Arnd's
> suggestion[2], it is now in access_ok() itself, plus the masked user
> access paths and the unchecked __copy_{from,to}_user{,_inatomic}()
> accessors, instead of in each generic copy helper. This covers more
> (e.g. get_user(), put_user() and clear_user() on most architectures),
> and makes most new user access code get the check automatically. See
> "Changes in v2" below for the full list.

I'm a bit concerned with this change. It impacts hot pathes. All has 
been done to get access_ok() as light as possible over the years, and 
nowadays we are on the way of removing __get_user() with the argument 
that access_ok() is so light that there is almost no difference between 
get_user() and __get_user(). It looks like your series goes in the 
opposite direction.

Also about the masked user access path, the principle of that path is to 
be branch-less, the whole purpose was the remove the test/branch from 
access_ok(). With your new check it is not anymore branch-less

For a very simple function like:

long mytest(long *ptr);
long mytest(long *ptr)
{
	long val;

	if (get_user(val, ptr))
		return 0;

	return val;
}

Without your patch it is:

00000000000030b0 <mytest>:
     30b0:	39 20 ff ff 	li      r9,-1
     30b4:	79 29 04 80 	clrldi  r9,r9,18
     30b8:	7c 23 48 40 	cmpld   r3,r9
     30bc:	41 c1 00 14 	bgt-    30d0 <mytest+0x20>
     30c0:	e8 63 00 00 	ld      r3,0(r3)
     30c4:	4e 80 00 20 	blr

     30d0:	38 60 00 00 	li      r3,0
     30d4:	4e 80 00 20 	blr

With your patch it adds two memory reads to read paca->__current->mm:

00000000000030e0 <mytest>:
     30e0:	e9 2d 06 58 	ld      r9,1624(r13)
     30e4:	e9 29 04 b0 	ld      r9,1200(r9)
     30e8:	2c 29 00 00 	cmpdi   r9,0
     30ec:	41 c2 00 24 	beq-    3110 <mytest+0x30>

     30f0:	39 20 ff ff 	li      r9,-1
     30f4:	79 29 04 80 	clrldi  r9,r9,18
     30f8:	7c 23 48 40 	cmpld   r3,r9
     30fc:	41 c1 00 18 	bgt-    3114 <mytest+0x34>
     3100:	e8 63 00 00 	ld      r3,0(r3)
     3104:	4e 80 00 20 	blr

     3110:	0f e0 00 00 	twui    r0,0

     3114:	38 60 00 00 	li      r3,0
     3118:	4e 80 00 20 	blr



