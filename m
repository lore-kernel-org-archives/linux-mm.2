Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9BD6B606A332
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 16:06:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hWp/7PUF
Received: by kanga.kvack.org (Postfix)
	id A42C96B05DD; Wed,  2 Dec 2026 11:06:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A1A276B0622; Wed,  2 Dec 2026 11:06:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 909296B0661; Wed,  2 Dec 2026 11:06:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 734FE6B05DD
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 11:06:47 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id DA90E80367
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:06:46 +0000 (UTC)
X-FDA: 85499521212.03.B954555
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf15.hostedemail.com (Postfix) with ESMTP id 1FBD7A001C
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:06:44 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="hWp/7PUF";
	spf=pass (imf15.hostedemail.com: domain of chleroy@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=chleroy@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796227605;
	b=QqI+4sCodEK9SCwMdNdxklN6p4ityWOg1p/iZY9jO7D+u42oLryc5fLm/cFEOE/MvVJEg3
	bm9aPkM5eknx7+3dgI5s+SJrjYiT8nPHqnoWHNrShbGMN0SYGipqM7W+VKUTwWfic8byEN
	Fv3TUyKRyRLbH4LTwgb8SOVoeBLJmgk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796227605;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=d6UFakdXganQDtJe83SFYjvbBNrcBBcnp5XxIkXwk0Q=;
	b=4H1BjYwqHLqusNClwgkQD85yGvfqc5xJDXoW7Jl5L46IYHjCw2v5c7N4/+7I5xYXRa7PE3
	2t1RQpff2iGdMltnriDqMRtDmplpBeyJs1MFSjEysLu0yynuhcHfdOjxQtHtxLS9o3IWz7
	44gJtC/1ZAEvwXfVJykrn6BznNZiHOA=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="hWp/7PUF";
	spf=pass (imf15.hostedemail.com: domain of chleroy@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=chleroy@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9FE3B61285;
	Wed,  2 Dec 2026 16:06:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6484F1F00896;
	Wed,  2 Dec 2026 16:06:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796227604;
	bh=d6UFakdXganQDtJe83SFYjvbBNrcBBcnp5XxIkXwk0Q=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=hWp/7PUFtg6BHZ65SUbT4bOKeDRyd/1EcMeHjUJg6VPgjn4Sg/dRY1CuOlgbnWzpm
	 NaXUUtBvtUHoHwDKR3wdPeRNvA7csSf+FQGStIaPpzIv+PYPOIOzOjM9E8AF4dVykS
	 E6ejfL2h5yDVTLdeYIE0L2DndozTpD6pxA7FKjj6F3kE44G2FhUriUUKwrFaeFCEyg
	 rMoDIV/0ZqOrjDeGdrJE8PCWzvd9QmpHSF/Owp0X0IXx1AHt7yU2c+QtSdrqdGwNsT
	 ZByJh8k2bXq+2dDxM8mJNqHgJ6igcfhDA3diHYA+z3XaZEYr8T4v9PWJ2vP3oRKF/N
	 hfYkYin5eVRlA==
Message-ID: <a62ed9dd-743f-46e7-a7f5-05ba1ddc23b5@kernel.org>
Date: Wed, 2 Dec 2026 17:06:30 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 00/12] uaccess: Refuse and warn on user accesses when
 current->mm is NULL
To: Dave Hansen <dave.hansen@intel.com>,
 James Houghton <jthoughton@google.com>,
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
 <ee6d6795-0966-4349-b982-76c10f6b94d6@kernel.org>
 <b7a920dc-a150-468b-bee1-1c2c22dd75c5@intel.com>
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <b7a920dc-a150-468b-bee1-1c2c22dd75c5@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 1FBD7A001C
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: xiiftj91ndmoytsofj9t1ytrgcysm833
X-HE-Tag: 1796227604-600474
X-HE-Meta: U2FsdGVkX18bzQjf8mAsIZF0WLVDIhrlo7f4YIiw8Mrfd2OyCcsCKvCf4KTBfZCsQN8n3B2J/MezsyAQCgbqDYB25KgX/DQqo0KXyPFBimGs9bhfiqKM6giTaxPqVRmVJ7XaFN+CXEzkWs/mFV2lGz+RYN/3PYx+ryqxeddaQEx0OsL9uG0VLkEJL3MdYsKwBiw9gp4lKQYKix4VKnspgdGv3xcjSm0AuRW3Z2Oe7EL9VezCzH/sLdJWVvU8HUvt0jw6PSdLkQS7cu3df/U/N1ePeQLR2E3Tp/pzB4yamknC8Goxdspn806dglzIuUyPUbjlcEm0/mzQqkSr+h5UohLsaWbidyFpqKJXGBYqpexaYipYkaiQWoa9ZDxftvqdPrQys/CuaIKMaHrXnBp0P/EJ0GaUB6iGVctq7dbvSuPA8mZNYCyO4ns35Vdw0ycAeaGi3tp0mRMztih62dnnECSqLbBNj4u8ZzVGofqf3wRi1qfx24p9Hxo8fN5L0DngDqM0Z1LzhOOcgYeK8PcjsOupDZVMs4Ljv3vIKLPFPSTOVsksXJWeBTUcwiyiNYHDNPgUzBRRpVj6EVyxAtUCyMr4RQUHn80JLlJWqgpOpmDUXyGlVDVIy5v1g+XB+hau9npYidoM8uzhiXf0FAQ9Ef/MFN/84xx+26quUgphuDQRw3o0In+OAF58NVB4ibvz18ESysOkmYZHh8+8DkEpJ1FveaI9WF7yDbDf5aZNHZ9U2fYuMz8ECBgQr9v6cwLJPNq/QShneUo/ebb7moOhLDYZBQ4uU+bqqN8fXGEdHhvQw56j7O4mnc7ReNopGbcFQlyu6IqrlnNcODHaqcC68k8/iynI1HJ1k7gmnowdRMrcBPot30S8MgYq2fY4iNgW+nuJ4UCNhxRy8ZNf8SoyjqaqKj7k7sep4p3VkviRkou6C8ulxv9qWHM3pnPnF0Axgkul51/3EkdIwTqAJ2J
 iZK2gajG
 hOytj+NnuDSrG/6c4QmmV583pUYZ2cT/fjnpieYGxPc3KpeLxsLtyv4oNsKwz6autEDQf44FKCRkMB+Ayt3nYmSqVeRTa/VXgFUXSLn0x1DAbcjRm0T8+k8t+Kpx1l+WhNIiqLGo7HavFnZeE6RUDoMOo/4Ik4lKrdOw90RkL7yvo/cDQ8i63M6Ssr9rfLjDjEPw3q5tzvkuRlcfLcCGxl/qLwdxnIBBuNxsy8tTU5gbAdo5c+ApW9Q2ZcPjogxpSXo8DBQiL30bDOwOtOb25Sh1/iXgFPGsc1OtOBd4IVZFU6A9u6ItGztsXSbm0vLPQnlUOw0+BQCNXA0zMY7mTpglXOKH3EuM3CAbpYW1WFRp/dcqwSD37xTGqEoCWDvew56I4ZmKcMDa+qbiYNj0Yrn6bZnj0WeMrQXdQ82SEdZ8j35xBp/BEVBQE1T9EC7qCwDT6LRnxZaNprnnC/dRm2rchOLzdtbWesxTxTYyqO/7l1vIDF8Mf1RQDXjpM+IVVxmUV
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



Le 02/12/2026 à 16:24, Dave Hansen a écrit :
> On 12/2/26 07:04, Christophe Leroy (CS GROUP) wrote:
>> Also about the masked user access path, the principle of that path is to
>> be branch-less, the whole purpose was the remove the test/branch from
>> access_ok(). With your new check it is not anymore branch-less
> 
> Branches themselves are OK. The problem branches are around access
> checks because they potentially allow transient execution paths to skip
> the checking.
> 
> In this case, the new check forces a return before any accesses happen
> or any bounds checks are done. If the new check was incorrectly
> speculated, we'd just have transient execution doing what the
> *architectural* path is allowed to do today.
> 
> I _think_ that's OK, at least from a spectre v1 perspective. But it
> could definitely use some more eyeballs on it.

Thanks for the explanation.

> 
> I do agree with you about the code size concerns.
> 

Behind the code size, my worry is that for a simple get_user() with is 
more or less a simple memory read, we end up with 3 memory reads because 
we first need to read paca->__current, then paca->__current->mm

Other point, is current->mm == NULL the only problematic situation ? No 
risk to have ->mm not NULL yet not the right one ? Isn't it this that 
had to be fixed by commit 2520694e6048 ("KVM: Reject user accesses to 
guest memory if current->mm != kvm->mm") ?

Christophe


