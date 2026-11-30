Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E2D3A606A320
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 17:32:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GhZpxMZj
Received: by kanga.kvack.org (Postfix)
	id ABDC26B05B9; Mon, 30 Nov 2026 12:32:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A6D6D6B05BA; Mon, 30 Nov 2026 12:32:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 935406B05BB; Mon, 30 Nov 2026 12:32:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 65B196B05B9
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:32:06 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id CC45B40B8A
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:32:05 +0000 (UTC)
X-FDA: 85492478610.01.241498D
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	by imf11.hostedemail.com (Postfix) with ESMTP id E4A0140014
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:32:02 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=GhZpxMZj;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf11.hostedemail.com: domain of dave.hansen@intel.com designates 198.175.65.19 as permitted sender) smtp.mailfrom=dave.hansen@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796059923;
	b=GpMmD/9HRN9fwqaSSWalOHf1jF7BpDzNagIfUBgkpwKgKPRAEM93TImz+mVrI2M5Uku28M
	uYGCFQ2LEjB+8rZ9sdTsGCCW0VEuL6q6snrdh5or3yOrYtm/idzp777eI7pgn0shF5dvUh
	hpCu0yyROXwp9CoXV4ZGtJcmkLey7vA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796059923;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8rYiNjPtSP/EWM64CovMbK92ocgpHWUJD+JCpCX4Ye4=;
	b=JkOLFAPNjr2mYKJV1uTJVz+TkZAPPl0e2eKsBHVB1VcSc2dDg8W2v+OZ9mcJYu2PjzJrGa
	XOI0kkMOw+17nPk0UTj3ZIzKdE8AxBE9M5p77mFrT1TV8oaoVYYIFSUd39z7/lNd40WyC0
	qWhmn1Vt7FtpOFu4GTaiPdMmz/zpB4o=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=GhZpxMZj;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf11.hostedemail.com: domain of dave.hansen@intel.com designates 198.175.65.19 as permitted sender) smtp.mailfrom=dave.hansen@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796059924; x=1827595924;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=8rYiNjPtSP/EWM64CovMbK92ocgpHWUJD+JCpCX4Ye4=;
  b=GhZpxMZjMIEncJshOa9Ik45hcIvlMlAk/JIvvG3PM4E0h4LEcMpICz4+
   iml69BfKP0Mp34rdxrupcaHs3hVvC+QJUiorVqu7BDDhsnpiqqq/sjBp0
   I1HSjb6MG7FF7tDUidnPcEVb+//epQrANxYv/VhtqX64CBSC0zDDk0wup
   V8M1JNWOXychfoX3lB556+5szmjpRwMYAj9b4gaBXfszK8MU5baatG6jW
   CztOy+446RsWEbuo1Kl/rQajagbeIMfxg7xRI7u7wB6Ug7yj8+WP6wUZN
   SoEHeqKLtDfQMAEglT+mLVESP80D4RWWOdVCznBrlXY94dxBIFwLUTNXA
   w==;
X-CSE-ConnectionGUID: tV4DkDGLTDCxTZrog0t0cA==
X-CSE-MsgGUID: m3OePkUMRNGzP6q0zBDTmg==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4965257"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4965257"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 09:32:01 -0800
X-CSE-ConnectionGUID: 5OeXIXRjRUeHFEGlndG5RQ==
X-CSE-MsgGUID: jJmKIuThQMSCiV65Mv12eQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="12884005"
Received: from smithj1-mobl2.amr.corp.intel.com (HELO [10.125.110.215]) ([10.125.110.215])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 09:31:56 -0800
Message-ID: <bd44c11f-6f2f-4b72-ad3f-a8a9af23c4c2@intel.com>
Date: Mon, 30 Nov 2026 09:31:55 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 00/10] x86: Quiesce text_poke() IPIs
To: Valentin Schneider <vschneid@redhat.com>, linux-kernel@vger.kernel.org,
 linux-mm@kvack.org, x86@kernel.org
Cc: Thomas Gleixner <tglx@linutronix.de>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 "H. Peter Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>,
 Peter Zijlstra <peterz@infradead.org>,
 Arnaldo Carvalho de Melo <acme@kernel.org>,
 Josh Poimboeuf <jpoimboe@kernel.org>, Paolo Bonzini <pbonzini@redhat.com>,
 Arnd Bergmann <arnd@arndb.de>, Frederic Weisbecker <frederic@kernel.org>,
 "Paul E. McKenney" <paulmck@kernel.org>, Jason Baron <jbaron@akamai.com>,
 Steven Rostedt <rostedt@goodmis.org>, Ard Biesheuvel <ardb@kernel.org>,
 Sami Tolvanen <samitolvanen@google.com>,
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
From: Dave Hansen <dave.hansen@intel.com>
Content-Language: en-US
Autocrypt: addr=dave.hansen@intel.com; keydata=
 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
In-Reply-To: <20261127201221.434876-1-vschneid@redhat.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: E4A0140014
X-Stat-Signature: 93s6k1h5ohuf9axnbpmb9mzc8e55dren
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796059922-684740
X-HE-Meta: U2FsdGVkX19lAu1M6sQP2BA1A8I7Xx6iRauNc8jHfiFAyIKVvoCTHN6y58HzkH20n0S07VZblzrA2nFSzlofLW4B/LOApzrIF1aegvaVisXxVOzLKe5MoWQ5X+TCZxCtUj3ZBGEOMlz1aUM1alSnSkxWdhPfYd+vZItT1cAJzt1LxwXyBupGcyaPFQkOiWhptIpb/jF1TK2Rxi6P+yJM3yDVhOQxZpd+C39o0Im7JXdt1IbSIP0YsBgk6pvgF4RGx8UMlDgHuDLTzRQZ6qgKx9WqMZJsvX0Ah7axrWsC9eghkKsVu+szr4KMZJuVn8lrS9B0h3O/XxStb6bhi/mU3mFuQ9KUfoIQzXCmVlinIr7EU+k0A6yrFLTLBAGw2qqb8H0f40CUuT6KUl+PjaJ/NE31TjJuBTM4EMvIqPL/7LsKAKfDnHgE1GJyOBA0UutTu8onAk0zrqbnxX8u31osmIQDaZGziTTl/5ZBZ6oOrPg7heeEnTBoPsLHYEP/r+IJQJ0MEMWWs2DCocuXuPRDBBGRA3hdNplq6AFDSUNCjEF9fEreJXbBklgBqsOhNmnDyUUg4kCLlErQxGMigEuLiBBJgCbCqN2F3ifU1JjUp3aqkrd0GqLklpq3XS5hfDn2K2UVfEMczNejuKpDMjEFXCiJlVAuZD6zrxJLDawJfFF+ptBDEC3VfGRirVQtw9R8txhkdTUeKcM19ja3WZ1FLLKQMn83greuNYRGXMfY0DSlrRInEpf9gIOPHpHtwf7Jq27uJIiW9438dlR8aAGnxOpocGxbkt3QqMnNMb9xgrUqWdbVYqfu7RZx8WPPuozQ2rFZFhWEHioQB8hbtcfXV3qAA9ZvLX0dkTrGSGiCD3CNae31m9uvwUYSDN3PkunDtPf8M1yXRwCu7jO1CaRhuH7zeoNEi3Hx6zfMFcUAV36WsKh/nhaUkXdO73xD7T7LLpcnISbVD0MWlQEYOCA
 /U1tvLLu
 jBKaP5cJujr+G5rnfkrH9AqlWd4CKe6ydm1hwdUMJF8pnupfbq6wpG99xHc7I7f5+hLLA3ZSHYx+euOx8QCwumnzjz2NZZXJqs/DN8L9pspMec1qRbuVgkPWmcr5w45kZv4t1/mx9Of9DRsX0thZFMnBiRGvCY+hXiyjJYHFAohTDbJYk7IBBHiTecsOt5WcOVcEZYmMDem+I6TwkcaS9M7lfoeLOil1mKC69JJwdJ+h7hA5+a02G0V/S19SlZp0nqwx53tG0BlPI+/gKwyu9lb54ZS0S9Jumx8nJSNFuCkargNAUHqruQo/XBUwAFJQScE/V1+QnzyfIey92cPs2QoE6lmCWHctF9TEbX/yAlsAqRHODUSBs/+cnNBMeVWdIk62JjMCXHrIDzqKMpYqJtlYHs4tJPxFIjLQDTDMVfA9GL/sjRBEaIotebqzR6fVL+QIho0tPPo2zH4najlIptEcTod8dwxibRBIXCyY+T9IHzMY39EBlW/zjQTj993hoAmKoThcjHidYoF4GYO3BwpCFJ8lo4hAUjb6eyOzoV+ENi/E=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/27/26 12:12, Valentin Schneider wrote:
> So yeah, thoughts welcome here!

My first thought is that it's not worth it. Want to skip text patching
IPIs? Get a Meltdown-free CPU.

The entry assembly is also way too complicated. There must be some
routes to simplification here.

