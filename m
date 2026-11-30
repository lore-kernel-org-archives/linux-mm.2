Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 26A76606A331
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 19:04:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TT+jgEJD
Received: by kanga.kvack.org (Postfix)
	id 3EBD26B05B2; Mon, 30 Nov 2026 14:04:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 39BB36B05B3; Mon, 30 Nov 2026 14:04:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 28C2D6B05B5; Mon, 30 Nov 2026 14:04:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id F27476B05B2
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 14:04:32 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 85EAB140B7B
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 19:04:32 +0000 (UTC)
X-FDA: 85492711584.05.A3A1F88
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	by imf13.hostedemail.com (Postfix) with ESMTP id 1C68E2000F
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 19:04:28 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=TT+jgEJD;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf13.hostedemail.com: domain of dave.hansen@intel.com designates 198.175.65.21 as permitted sender) smtp.mailfrom=dave.hansen@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796065470;
	b=Xu0AqmSEU6aSQqWpX7brpXecDmNJFVZlHb9asugsC3Gv8vq3SDvStker4ja107m+nhUfrx
	kictUfdOhKlJMA6noaeD8BlNtEnx3EZSWHya19q4L9L5LAHdeaHg5vT/wVo6LaA5dLDedO
	w6hIbGjgahgDMuBd2Odj6yGAKXUZ9y4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796065470;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Qo0YNwkiP8XI6rFYoqiPJPjBMF11yGzPaht+ktNA/bQ=;
	b=xAuHlKQy1fMpvoLDeDFEv2KoGvEXWr5ykPwdP3BOv6T3AYkh6O6iw4l/Wk4dzzO3LrVlbi
	y6aWDLKag5QrRDihqqdD+QP24kG5xoOW5W/EJTJNKzUOeB5gw+fQsZ6O+UVQQy6pxN9RtW
	Q+jkEedZvSH5nq1S7GDutnjaj2ASomM=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=TT+jgEJD;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf13.hostedemail.com: domain of dave.hansen@intel.com designates 198.175.65.21 as permitted sender) smtp.mailfrom=dave.hansen@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796065469; x=1827601469;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=Qo0YNwkiP8XI6rFYoqiPJPjBMF11yGzPaht+ktNA/bQ=;
  b=TT+jgEJDJ0HC2lZVXIfl91HXhH7q1vYb1vL7EktU12aA+WuMHT5p+pei
   EPU5sqrhAKPAQFTuggOuzHcFNOkDScDBK/juCPIQvMEoFBPlG8UQHH6Gb
   ZFn8CRIyM6SgbpyQTHTFqkCZMxwTliAnsM0zqfCfdkujlyoYeQtojliQB
   UIzDFOItyHVcSFeWYjKHGq3ycoZmTs7BVgXqu0jG70r/NN7h/vfZb7DU4
   fWIKWF/HxzxEWBJJCapN0rDflyxU60vdY/TR2dgbq1TRf1INJVjDL7tQg
   uQDKJ14yAWsF92ozPas6/+fchN9hQ4QVhmvSIj+52I6PLLrRGL2wyvS3g
   A==;
X-CSE-ConnectionGUID: aBuQseoDQoWhJT4qB5W8zg==
X-CSE-MsgGUID: Oo5CT9yjSq6bFl+cdt749A==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="5010085"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="5010085"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 11:04:27 -0800
X-CSE-ConnectionGUID: sV+CidtBRLm8GSotZP74Hw==
X-CSE-MsgGUID: H/UGmDnmSV2W3cTX+3EoUw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13185838"
Received: from smithj1-mobl2.amr.corp.intel.com (HELO [10.125.110.215]) ([10.125.110.215])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 11:04:26 -0800
Message-ID: <85c2ea19-a274-4a64-b8bb-b30ba3b7ef55@intel.com>
Date: Mon, 30 Nov 2026 11:04:24 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 00/10] x86: Quiesce text_poke() IPIs
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Valentin Schneider <vschneid@redhat.com>, linux-kernel@vger.kernel.org,
 linux-mm@kvack.org, x86@kernel.org, Thomas Gleixner <tglx@linutronix.de>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
 Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>,
 Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
 Arnaldo Carvalho de Melo <acme@kernel.org>,
 Josh Poimboeuf <jpoimboe@kernel.org>, Paolo Bonzini <pbonzini@redhat.com>,
 Arnd Bergmann <arnd@arndb.de>, Frederic Weisbecker <frederic@kernel.org>,
 "Paul E. McKenney" <paulmck@kernel.org>, Jason Baron <jbaron@akamai.com>,
 Ard Biesheuvel <ardb@kernel.org>, Sami Tolvanen <samitolvanen@google.com>,
 "David S. Miller" <davem@davemloft.net>,
 Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
 Joel Fernandes <joelagnelf@nvidia.com>, Josh Triplett
 <josh@joshtriplett.org>, Boqun Feng <boqun.feng@gmail.com>,
 Uladzislau Rezki <urezki@gmail.com>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Mel Gorman <mgorman@suse.de>, Andrew Morton <akpm@linux-foundation.org>,
 Masahiro Yamada <masahiroy@kernel.org>, Han Shen <shenhan@google.com>,
 Rik van Riel <riel@surriel.com>, Jann Horn <jannh@google.com>,
 Dan Carpenter <dan.carpenter@linaro.org>, Oleg Nesterov <oleg@redhat.com>,
 Juri Lelli <juri.lelli@redhat.com>, Clark Williams <williams@redhat.com>,
 Tomas Glozar <tglozar@redhat.com>, Yair Podemsky <ypodemsk@redhat.com>,
 Marcelo Tosatti <mtosatti@redhat.com>, Daniel Wagner <dwagner@suse.de>,
 Petr Tesarik <ptesarik@suse.com>, Shrikanth Hegde <sshegde@linux.ibm.com>,
 Dan Beimborn <Dan.Beimborn@qube-rt.com>,
 Pak Hung Vincent Chiu <pak-hung.chiu@qube-rt.com>
References: <20261127201221.434876-1-vschneid@redhat.com>
 <bd44c11f-6f2f-4b72-ad3f-a8a9af23c4c2@intel.com>
 <20261130124446.72136a89@gandalf.local.home>
 <75c1f916-5696-4ac2-8c47-5d44fa567e98@intel.com>
 <20261130135027.364e6272@gandalf.local.home>
From: Dave Hansen <dave.hansen@intel.com>
Content-Language: en-US
Autocrypt: addr=dave.hansen@intel.com; keydata=
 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
In-Reply-To: <20261130135027.364e6272@gandalf.local.home>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: t6ho4tad99p3r7zzbzeq1zz73sezuwjn
X-Rspamd-Queue-Id: 1C68E2000F
X-Rspamd-Server: rspam06
X-Rspam-User:
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796065468-730660
X-HE-Meta: U2FsdGVkX1/2lq7DfAu80QHy2HUeAqGOTq+6mY3CAOfl5hMawgH+YcRQpHhAR+vVhjZU3DjRHnh8z6nANV4E0gVUIhW7c+ziNo1sr2xgwsaNO2BWhe33NxWjovUUa4onjziXKgzEEwcyyKbIiph+k0vs0rVWQO+skR/M0sA/lL2sc3EqhjBSINWZ86OKNw/7s2SnE/x54QXcZfqfabXksrJVcAe6gHiCtBeq/YkRXhZ55uP4rateOW4fFxhvGQsnPI/oH7VG64zWix3+r0u6gB6tFSK45vmJT01KWYtAxO+poviozWG9DR270uXwz19ZihuIavaPkwqxpixLUumbR3JYXrv/F5WaieQQ9/pouYPRp83b+hujysVweD/74jZYaGfEQn9jfD0voefNLlXbBpYYHW2qFSl3trtKtyyL76vukgqiinKVgTXd0pqOdHzPX/tDpFgA9EK1kCCIWUnSPqm59OjsN4/sz/B+F95DvODXYDwrbq7qeqc2J81OYZoVyd3NELeoYP3Z4kKtGNESW+hrUCiuZV0aa+J+JF3wjkINXmY48oQ5Ag6J/Ymiqx0f0JiVCDRx3Ch+9PGJ0hItSkIWVBM0Yj/pzvxoEDGDdO82ALa56J3xy+FQtSvrkPD6BwNtcQwtwVjyFdGcPC9azAV1oppF0tWLNRo/L//pi5bVl9xdpII2i+WJoPYNU0t7i6P9EnVgI//zHQHbLFGfMCeH39WWT/16KK5UKhqmL/+VfFvffqbj/PXYz7J9YEE2DYA3pMeuB3Akw4zfW7FhkkDiB7HDHwZjazGpQkk2B//VGz1eh/UJ77uKOSnstRMJjKqFhnCDfqAnXrLEF146u1C/OC/pjpCmyB6Uf3He1ukyqq5OJs8XYhEnBQDLsHpOGBSnTCs+Cp7/L4PrgrXNHhzakElYUEJ16SWnZV452PQUKpfqrWiiKsEsdClm0cRJi3ACcHj3AAO/96qHN1X
 j2ei9o6E
 24zhse0XQm/a/Vr96juk+J9IwaaYzbu5TsBfWHuS7DmB6WjHMQ+u/qTGAS5zlHDUILfD4qQJZwqrnyvjAm7Ce6FDBqDXA1YvaF8GJjzztVdkZttHzfk7Zx+VjGDINZQ0fjLbwHFZVeeFPgpLHs1yulhIJWAhUea055HSpZ/Q7GTdzg9dYSezyjp54a7L/QJj2N87KNAKs7W2UgpM6CJm+DiiEmDvbyS7NxZ5mmS32MZcwSzd3T0JKh5eXEIUUg5MaxH3jjiP2ccsej9O3QJ+6W58O9tmlX7/okQV9GI5MNxdHVMakkO4SckPcR3G8MYyC9BWJimTnOI/gVMMNKZBqx03LzzOoud+m42mzDm4rWv7L+fue2yugkmuLbmRiy6pUl/poIFt5yYfvagVzIsu0OUPA6NgB9+pF829gFmrOkmV1HJbLQrZ8Zo7V8i3WC5AtA0bq/95yIqvxHbN+qPiCZlZgNoGcn08VlzIVYgUd1+M8nKM9JP9HiBUzrm3eWfL7oB5/cJkAWw2f9s4dTlDlA1gdPWBGUTumLa39xb3ESI6bNYE92UZ461tiXow1Mg236vsv
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 10:50, Steven Rostedt wrote:
>> A. Get a Meltdown-free CPU.
>>    Pro: Simpler kernel maintenance forever
>>    Con: Lots of otherwise-fine CPUs can't avoid the IPIs
> I guess my question is why does a Meltdown-free CPU not need the IPIs?

Oh, that is a good question. I was forgetting how this thing actually works.

I was wrong: meltdown-free CPUs don't get to skip the IPIs. They just
don't have to worry about the per-cpu data structures being unmapped
when they come back in to the kernel.

But there did end up being some substantial complexity with the per-cpu
variables to make PTI work correctly. That's the part I was reacting to.

My overall reaction is still the same, though: too much pain for too
little gain. There has to be a simpler way to do this.

