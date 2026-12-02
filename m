Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D9188606A335
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 18:07:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=R/7s2sle
Received: by kanga.kvack.org (Postfix)
	id 649C76B05BA; Wed,  2 Dec 2026 13:07:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5FAA76B05C1; Wed,  2 Dec 2026 13:07:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4E9396B0661; Wed,  2 Dec 2026 13:07:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id DAAD56B05BA
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 13:07:23 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 8448F4029C
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 18:07:23 +0000 (UTC)
X-FDA: 85499825166.08.45A7677
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	by imf11.hostedemail.com (Postfix) with ESMTP id A39CC40004
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 18:07:20 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b="R/7s2sle";
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf11.hostedemail.com: domain of dave.hansen@intel.com designates 198.175.65.12 as permitted sender) smtp.mailfrom=dave.hansen@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796234841;
	b=27dFkekLq8tY4dJFl7P7faEF70gqp+C+tae0R6+rrXxAgSCsE/OR0mhoBeCn4ghWzMERQS
	F/QLSh3E1ZYgwpsF4JOeUCmByaHtjQfML5nQIWogIwYUMKXE66zeQYrtqJgsPx8yYKwN6i
	EW/OE5GeNVgt5X1K+n0cjtypDZer2iM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796234841;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=R287TYc8Y6gjKs4BCvi0mC/KkbSowa7HJqI3Whu3Lo4=;
	b=dGxroubMQJF2diSaTUYok4W421ptHZ9KuwQXSwBigJDWhp05RkL0PNb9ilTsQevCdWyy39
	7SK5PGATmKReCBFozCpenoVS8KUhIeR1YKNDN+iCzkiW2bb0E4+n46Vvz3pVrcpsSBZkpo
	OkqSbTzUtPB8YdOKoLuNmAm3tX+x/fE=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b="R/7s2sle";
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf11.hostedemail.com: domain of dave.hansen@intel.com designates 198.175.65.12 as permitted sender) smtp.mailfrom=dave.hansen@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796234841; x=1827770841;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=R287TYc8Y6gjKs4BCvi0mC/KkbSowa7HJqI3Whu3Lo4=;
  b=R/7s2sle7VR2/sgSOtnZxSK/GiuLmi230Yl59TQnQeQ5eQIWSr9EWJy4
   BKy6yqZq/qitD0oKZ3ru7MJrLBihrMJbseclw7JlEVre5pLUwx0gP1TxP
   xMmSEH9eCO5i5PQd65vdF/6f/NzCCxlYljO2wTUyxNRi7vDOd/Uhyomkp
   mI8Z9ySCtZ3Dh+VD4mPLVEhlWwsrdvkOSVv86G65qVbjbjz3kZ91bgw0a
   ys8EmIE3BXZhxykP9PLpmb6S20wAgylnTnkZjUjrsEI+ZLTZvAzhVrWjL
   XK09f10D0P+lcaqep2rwld7jn1XMQYJQGoOccDeOAY1k3mE+HLeV34Ou+
   Q==;
X-CSE-ConnectionGUID: jvCrWOVLTC634rCJuDdi4A==
X-CSE-MsgGUID: D6dEhtjASOaLM1feMQV3Bg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5084804"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5084804"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 10:07:19 -0800
X-CSE-ConnectionGUID: 5zjY3jUxSP+tlFqp02t/1A==
X-CSE-MsgGUID: 4byRZC1GSP2noiDT0gxxAQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13561923"
Received: from sghuge-mobl2.amr.corp.intel.com (HELO [10.125.108.33]) ([10.125.108.33])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 10:07:15 -0800
Message-ID: <e4e5bc3c-0988-4164-87b4-039c451c9530@intel.com>
Date: Wed, 2 Dec 2026 10:07:13 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 00/12] uaccess: Refuse and warn on user accesses when
 current->mm is NULL
To: David Laight <david.laight.linux@gmail.com>
Cc: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 James Houghton <jthoughton@google.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Alexander Viro <viro@zeniv.linux.org.uk>, Arnd Bergmann <arnd@arndb.de>,
 Sean Christopherson <seanjc@google.com>, Paolo Bonzini
 <pbonzini@redhat.com>, Jim Mattson <jmattson@google.com>,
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
 <20261202174146.2a41aabb@pumpkin>
From: Dave Hansen <dave.hansen@intel.com>
Content-Language: en-US
Autocrypt: addr=dave.hansen@intel.com; keydata=
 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
In-Reply-To: <20261202174146.2a41aabb@pumpkin>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 7s8rwmjqhh7iuyiwfnhtnpgwkxfuneto
X-Rspamd-Queue-Id: A39CC40004
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796234840-315698
X-HE-Meta: U2FsdGVkX1+lib40kqVH9i2GKpcghV7eQgWAildiqlEtk8EzgYgC+I/9kukcEDbYS1koCrY/UhFB+jvlnUz/6Gh1pDEdTbLpmhRNK/lxBltGyR6JV2t39/J4L2C1NfLebFOB7FxX7xJRReaPBUrF2Xm4OdkSEMOItFHaRMsQpmGkGOx4xidKOUEKAMhcn0bmO2k48rrmYXyLocwSDdiKhpK8SQj9+Mj9dRSp/AdCR+CBjC93XvsSYcLV8Y1XlM8W0ex/MZVvs1zSZZkFvkF7LynaIFJrvW19ztSFjOkJuFV0EQQqkA8NYh9ThArbSEAjoU53cmFhf/Nfn6gy8YbdQLrkdwIQHJFtwSAH2yHAFpFIpmTe7uQ1wCS7eZZgwGBPaOE+mQXeZSys8fnr6LNMaiw2RQiFfTjqPAxGtehRknX74FCC9fc/aieux9We3L218Z5vZalhVMc0KttGYdIGQ/8NnKxgVduz5l6cvMj4BwX8CJTpIAzu6c/QPE88OmOFl3iRIXGFsLnhvMHxqrYU06tt0qo/Dd4GY9FQPB+PNKsExhy4A27poCA6h7vXIx9B0FnKLvopmcgQ/ZxqAZPbFlkD6pY9DgaW56217HAb+RzA5bQxrHs452YqfG3/Udg/O3palcC4JgVYinFjaLiiG+pvWq63gYf9zKqCRDUh5sbQjhyAX+OC5v3uJSSbTmZ7VM3RWh3FvR36JaYtN/Y6+6oxV/bhsmFKkiZ36LvuK3sPtuJZRunuuiBnlWXi6VGKRW4D7TPBUPI/ieELpxayU+pPrxlm4wqtYVxcqqRToDKqxxpKb4ToHEGzrTMlnbwmnOPeuC9hfTG0dQiSxFZJkdB0ZGwI1uz3Qxw3aqGPDjRWLlEbamEP9jP5BEWH6tminbowY6jP2Nq8DR3lteQym4CUqWtSf4w/a4NExYm+M+PUjahI0RteBFOnjtpZLjVk3dsLiQWRZ+oAaalHogV
 bnUzGowt
 DECuM0tvI9ShD7quL+qa170sD+hcatByNvJnK9+PljNjDS90yeQh9E1BkMrU/rdvgTWC149bu7sYen1kQ9vEvc3KzXPLpEi9dZRJYC19ryownY8cXc3gVKjBcEXVOD3exya+HnHVXgdJ8qF7ya4VKoHuB3UmbWS+qiD4BMwfzGqr0oaJDH5S8Vm+X/evh3oBC0dHB0LXg/R4Cet//9m4oZ5NwM3ZTaxzjMe+0LPON840BdhMhbqHV2DHcESTywS/3z2qz3Vup+vSpiPogd/P5BfQvzS/G12NOTJd9yerfcOFxj8iBpPBGvok4St5pWASBazciTQHm0XlSWfEfYCosC5ruVnOf6C87q0HmNiL3vSe5rhLLttYYLgMA6eZIFi48J0wVgIQw/YpL9zrgBt5cgum21Du5MPRJyFYelOrFPJwnYD0Qz+ePGYg/UR3mUJk9eUQL04Sate+EqTtap1BdmFaP3f4+kc+ohlFyQH10cxXuhS9ihL26qSmNZsLJi+euHTt3edaUb6E6I08=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 09:41, David Laight wrote:
> On Wed, 2 Dec 2026 07:24:13 -0800 Dave Hansen <dave.hansen@intel.com> wrote:
>> On 12/2/26 07:04, Christophe Leroy (CS GROUP) wrote:
>>> Also about the masked user access path, the principle of that path is to
>>> be branch-less, the whole purpose was the remove the test/branch from
>>> access_ok(). With your new check it is not anymore branch-less  
>> Branches themselves are OK.
> Sort of - unless they get mispredicted.

My point is that misprediction alone not the problem. You have to pair
misprediction with an attacker-influenced access. You can put all the
branches in the world in to a path, as long as the attacker's actual
access is neutered.

Look at _inline_copy_from_user(). It's full of branches. But, it's safe
because all of the paths to raw_copy_from_user() (the potentially
exploitable access) have mitigations.

All of the paths that lead to "goto fail" are safe because they skip
raw_copy_from_user().

The can_do_masked_user_access() path is safe because it masks the
address (mitigation #1). The else{} side of that check is also safe. It
has one path leading to "goto fail" which doesn't do
raw_copy_from_user(). The other path has a speculation barrier in it,
which makes *that* path safe from bad speculation too (mitigation #2).

