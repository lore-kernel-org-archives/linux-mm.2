Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0421A606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 15:24:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hUUeyWHz
Received: by kanga.kvack.org (Postfix)
	id 06E046B0610; Wed,  2 Dec 2026 10:24:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 01ED46B0611; Wed,  2 Dec 2026 10:24:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E02276B0614; Wed,  2 Dec 2026 10:24:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B04C46B0610
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:24:25 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id F3FB41C3826
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:24:19 +0000 (UTC)
X-FDA: 85499414238.08.1506933
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	by imf08.hostedemail.com (Postfix) with ESMTP id 2E66316001A
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:24:16 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=hUUeyWHz;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf08.hostedemail.com: domain of dave.hansen@intel.com designates 198.175.65.9 as permitted sender) smtp.mailfrom=dave.hansen@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796225057;
	b=4x4qii+XCWIAf5bFrt1+MwofOesT+CIyrS1ztwR6tDkiEZmkE07K1Z5xnbmHTFKWCUfZYk
	Xf9zhfRn6WQkJq3kQyM7NjZEZe0L00bhc/JopMMJ7RxY4WX5u++nqr7IGmc9XJbmzUoA2K
	FQ3KJZM1Nfqj5IOiStmokK0XKuvB4fs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796225057;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JzLE/LlLoGJP0lgVwHDpmBYHYAwKcula9f2ro/NVemc=;
	b=q8KzgSVQf4v3glbK203c7XfifI1pHQUYGc8QhZ2WSHCghZtswPQ/g8MrymGsKNho14BeTd
	8C0uUlOjqej+BSSij2Mqs8fJb5Wg5SRaN2FBH6xiwskOoUZnd99L1krzeTFy5db/u4ZHvB
	ru8ZAgR4SnDx5n/BLcDDqtDL6pxTc0k=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=hUUeyWHz;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf08.hostedemail.com: domain of dave.hansen@intel.com designates 198.175.65.9 as permitted sender) smtp.mailfrom=dave.hansen@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796225057; x=1827761057;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=JzLE/LlLoGJP0lgVwHDpmBYHYAwKcula9f2ro/NVemc=;
  b=hUUeyWHzgrv30vCgbNDdWwkWG5IEHB7gP5SVSyoFBZpgmO281/Ul8UNj
   zKqlNop8evvY6N43oTmyx6zDilU5uz4w/uBHDD6NKWfz7kWcWAgpgv22Z
   FaOd9tAavsGn3Ek4bCgx7egRIc7zLWw4RyfxG4XQ/OU0zx8pyW0orQVYD
   D2K7Rd2JvoHw50Xk6ARvXac32P5FquKkTtYgY8QNBCOH4e3MJHk+9redn
   V5HnOdw42mm+0qcJKyQX14B3ddhK/MNhDMIElIZV0gVyaW/nWWxY3ROA6
   F3Ko2fjbXQBPflEssMg+xtniRWkyygnV7u+uRY0C+lGAGi14Q3qwpMmPZ
   w==;
X-CSE-ConnectionGUID: qbvipFv9S2GMqv+KbCiHpw==
X-CSE-MsgGUID: Uxs/GS97Toq2x++vO8ZueQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5063352"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5063352"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 07:24:15 -0800
X-CSE-ConnectionGUID: Urh1vsWMR4ehlCTxBZ/S+g==
X-CSE-MsgGUID: FMxBo6RRQaCNELAbOXtxjw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13353228"
Received: from sghuge-mobl2.amr.corp.intel.com (HELO [10.125.108.33]) ([10.125.108.33])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 07:24:14 -0800
Message-ID: <b7a920dc-a150-468b-bee1-1c2c22dd75c5@intel.com>
Date: Wed, 2 Dec 2026 07:24:13 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 00/12] uaccess: Refuse and warn on user accesses when
 current->mm is NULL
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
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
From: Dave Hansen <dave.hansen@intel.com>
Content-Language: en-US
Autocrypt: addr=dave.hansen@intel.com; keydata=
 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
In-Reply-To: <ee6d6795-0966-4349-b982-76c10f6b94d6@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: ampzotmeszrp5cxhdarj3rkc847xbyq6
X-Rspamd-Queue-Id: 2E66316001A
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796225056-458871
X-HE-Meta: U2FsdGVkX18a6Cc82wVDddiOi5ICY/ekTVsTQugcKt+ZbwrjuhOA5iRgQbgTodmgAxr7kmlNhQa3cgU1Us2QKGBstk/1E47YrHP/A5DGgcZRlqXMY8i/JEx6wfSOixXIB4OnPvcqUJt6fLUO/thc8lWUGPot4SE1h18eRvRVfiqUDppvapZb+dWlGHyl8hNFJ+7zW3/ELXxsOMVVRqwk9mPpuWotVAXTHhnC/wgjwHH8YyOmOYmABvcbeh2iytlFKAd1LY3elva7Pe6rSMzxZUOStGExXxICLt9EPldmWpU2+m3MMU11FcUQt8gaQLV+xBBQZesmO8tfgSnjUtVhzFOl0nj1G6OPuRKThRtLTdjNrI+w0cX5KcEmTPATOCESDs1nMESUeq5jYO2JBYGiBkOCBeZXr5KwhgFnYm94xK7IivOTi4QmyJU3tYgPfkhkgPfraH0s/c1Bp3qqkKcYWm2qKxSA7OimGrzmHhYNBU/PJE1mmDdDVNxFz8Im8YnTcg5bdkj2anPHQjl+eZk5jd882XEwpIiLxIQmdSSNw0DOx1eOnzQgWUhblFW1tcM3uKiRb0hhG7LS8bbe/ckWDQGcOG5kQ/Rjan8sDGx1A/gNTWouC02HRpEWTsokh6uN2oGyN3CkIHb1CvUGoBkkpDAfYZ1Ovm1GhTEm8yvhUSqtPVpyCf55rqgwN5E7FmcU7Mq6oZbEvbnGoFIT3ooLgx11CSK3NBgSach/Zc0696ssSI4lJaotCu8GxxL/8TG6A7M1MQoqPz5Gga7toKwU6nH8LlqIQ47E7TtzYkCzIAmTS/Tpw69P132T6ku6zIPQKR8sRnbu9tPJnaHgYcTF5Nx1DlxsLdIBJ1Tv/jK/xBe2veRj9arB7dfD7RFgRvioLhMIEARAd4ujRPlzETiI+/RYnL8NExqIelXf7aZi/RIHatq+zji2XIzEF7GbKt56GYi70M/jfL3w6lDF0t5
 2spiElql
 xXHsSbDCcnmT7pw1d1ztvLeCMbvRXtGgf8fQW2Z7f9MVDRt4wTkewkgcd0qtagaGVDUUP3JyJgmpKE8LwDUf7WfVZQUAd8ztOjVn6wTm+sOypmK7yebf0idUyPEF3Mw7T7QC75taZA42dt3CeGWhFP739k3KsHZ3oleuADDmtB2Qcqbq7kFi/CoFIUp3e6zPhD/5R5sqcJuXoVLN1o7U+L53q1qpZijqhRzjWV51Ov6A8oSfnWpULqhY2QOCn2t0Kj1Xd37JebWSzzrCRqCbZlDJqHhwkwSDkYhqJsT9pA6eoY823lBZqQnkFNITQrbDWM6o1RH62+hZxPqABgDEZFoVdH5fof10k7H4Yd/oyyFvApj9wqTi7SL4ENnTzg+76ZHoE7RM644p98Coo3IGowfVEY0ThFRHsGG+CyY8NFJfV+/2QWG7ikCi6EhaNAEDMsMtXQgBsfkKF/wsKqBC+zfLWpDjXcSzswur4
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 07:04, Christophe Leroy (CS GROUP) wrote:
> Also about the masked user access path, the principle of that path is to
> be branch-less, the whole purpose was the remove the test/branch from
> access_ok(). With your new check it is not anymore branch-less

Branches themselves are OK. The problem branches are around access
checks because they potentially allow transient execution paths to skip
the checking.

In this case, the new check forces a return before any accesses happen
or any bounds checks are done. If the new check was incorrectly
speculated, we'd just have transient execution doing what the
*architectural* path is allowed to do today.

I _think_ that's OK, at least from a spectre v1 perspective. But it
could definitely use some more eyeballs on it.

I do agree with you about the code size concerns.

