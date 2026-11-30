Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1B9B2606A325
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 19:40:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eUwefD8w
Received: by kanga.kvack.org (Postfix)
	id 1F31B6B05B0; Mon, 30 Nov 2026 14:40:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1A3156B05B1; Mon, 30 Nov 2026 14:40:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 06AC96B05B2; Mon, 30 Nov 2026 14:40:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 50AFD6B05B0
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 14:40:55 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id C7DBE120C2D
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 19:40:54 +0000 (UTC)
X-FDA: 85492803228.01.B9FDBE6
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	by imf25.hostedemail.com (Postfix) with ESMTP id E2786A0012
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 19:40:51 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=eUwefD8w;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf25.hostedemail.com: domain of dave.hansen@intel.com designates 198.175.65.14 as permitted sender) smtp.mailfrom=dave.hansen@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796067652;
	b=PhYE+HDhg0evly/aZWq9/tU16Qzz8ykPI8Dj8aHk9kvuJYdJaMyDQARhu6H0cQkQ1ztOgz
	1XQqB9MMNaFtTYM99LgLZfujduJGlxF2+KcfN09R1YsYLCoDYgaSL2OsylvQ37UmLpuIF2
	nYP7KD2Lxw2m3Ypc9TsOvUtbREclw70=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796067652;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4uTT7S99GNrDv+QYV5pqbsAfPEHbM5VGBKbF9+w8Hjg=;
	b=bLFw9ai38PjIZSLe8OLj93j80KzgUqS91LDrOmnVgo6Ho4swamLbOTI40C9VgLd10gLci0
	VuIMiDF0T0d/KOvBas+5syh1ZmXv13V9zMFmrz08R6cADwwB8XprITWpc60Nd5ilGyQSRE
	hjLGl8BJra42TovIv4x2lccEbY8anMo=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=eUwefD8w;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf25.hostedemail.com: domain of dave.hansen@intel.com designates 198.175.65.14 as permitted sender) smtp.mailfrom=dave.hansen@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796067652; x=1827603652;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=4uTT7S99GNrDv+QYV5pqbsAfPEHbM5VGBKbF9+w8Hjg=;
  b=eUwefD8wOEZyuwIlQJN0SmLIXJHotpiEV6Y7tTnwmTkdUxpfxtGVPY8l
   XhlW4XPzpqx1oOrXlWlK7GSUgX22ZVKTUeSgEPDrY1evO8335pnvHupbw
   fxIAfHZ66KUDSpd8DOicbP11ydsARgYfUBQRaUK6XFaV0WsevkllFzqfG
   XkfsIXFXwNAfy1MGKNaMD4pNGC4TK6jcTk4jmchA+npPYsHiUXvvlSwIV
   NJmlwG+yCC6S8gQN7f/99BcpWL/aa1xrYmq2+bJGEXO5WZllH9o3u4Umj
   uB6eriIqwWDXKkH188nJk6zB4vvTc8ZfDgU2xB/trL+JrW8ukkSSfNgIz
   g==;
X-CSE-ConnectionGUID: /2u209xtQjuc9/qfPtX7ZA==
X-CSE-MsgGUID: maEe5T46QuaIpzMxHxoqYA==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4822601"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4822601"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 11:40:44 -0800
X-CSE-ConnectionGUID: kPpCZ2RKRuOAtKv2fZN9wg==
X-CSE-MsgGUID: ZpGSEAyASGKTtSC/+V9Wpg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="15025117"
Received: from smithj1-mobl2.amr.corp.intel.com (HELO [10.125.110.215]) ([10.125.110.215])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 11:40:43 -0800
Message-ID: <08791bec-73d8-497b-8bd9-4787d5325421@intel.com>
Date: Mon, 30 Nov 2026 11:40:40 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 00/10] x86: Quiesce text_poke() IPIs
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Steven Rostedt <rostedt@goodmis.org>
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
 Uladzislau Rezki <urezki@gmail.com>, Mel Gorman <mgorman@suse.de>,
 Andrew Morton <akpm@linux-foundation.org>,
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
 <85c2ea19-a274-4a64-b8bb-b30ba3b7ef55@intel.com>
 <20261130141551.48e2a4a2@gandalf.local.home>
 <cb598f55-5140-4ebc-a14c-aedb5a808b15@efficios.com>
From: Dave Hansen <dave.hansen@intel.com>
Content-Language: en-US
Autocrypt: addr=dave.hansen@intel.com; keydata=
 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
In-Reply-To: <cb598f55-5140-4ebc-a14c-aedb5a808b15@efficios.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: mqkhzpugnxan7b9ebutnhauy6b4yarxa
X-Rspamd-Queue-Id: E2786A0012
X-Rspam-User:
X-Rspamd-Server: rspam03
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796067651-504676
X-HE-Meta: U2FsdGVkX1+DXjeQSlzhYcoeycFpvETDGTzFWhGzBrzW3V+FyUm0B0K4u2QS8fH4ti9pWHdj2Q6g+lLYUI4noeJN03BL8RsA5kSCvdCFkSDRKhz2JDuWN0JS12mDpY3vbcKR6O3w33BvJZmLNK5rg6q8edvVrB7SydP7PzKN3r1xRYY7KsOjgvTs5fX/mznPUa6nO/O+NHj0KTWrvQq7kIdPAAw8gwEqWQf0DOCwwgfi+Lu/bSTx31kK/j0BPHdY6KGEKF6gyY9fygQ3kQIhPdZzKyPB9+foy7WV9qQ2xCtbft7qbLWG07V2+xty7AxLQEkTmgm6/Dxqs8KLsoKsNy9W23cjlvpCawKwPnHCt8OVHGIZM5oypEuGFHhABqHV9IBiLaWt+b312DgwWtx7rNuPw5oOJv9LG+XMVJ8XOkteygFouySG5uluDlOhHJNd1bZbnhuPk/0T2NPn7+qOqv+g/+Tg+TdcC+AHMnpkM4mEQ926Z7t6h4b8aJR4pAfr3F6DkVBpiGHx/3OdNaNV8yz3WEXP/B6W3rxTfOU5FFvbQ5mRJ6zzAqT7RqOkiGOE7jGpGNhVwVbtaml3jrIbs2zE7PU8hTApnjhPnRoa8t55dlrVFw2QTcwI91Xqo79vGuuKlagaZPd982KuwiJuoL4H+bgWaM8lWoN/8BOeYpK/HZyeCBHPsiIq5MqDb9ejoSZHsziqZDnfBqqC4Rwe7MjOIscgOCSuAj9OnkhKyAeSoWDljlREGraa8mCk3qlqMuIgeBiB/VYywFWrz9jblZs58IUEkDeGl39uYflt08PpjlHilO4i5vU8fLQZlBx044j95E3NVrAOy6q12r/qe+AJWj6P6JsRRdSwrIOenfPYAzUlF+yhnLpq38XjMX6+oRhzeuYTvz4a6l0kyIbSTeSCSyhF3d26Iaeid2uprS1OdOJQYaL/Cj+HFrG7AlybqI9EqaXccCbp9ijg9PF
 +NHSR+vR
 idYsYxNkf4ON51GFm96j1Xi7UuuMKKPLzGZ8iGjB8lhLGpJ/zvBPcEHQw8Mz3ebfu/86ZnhuF7kV+RfxrMCPxQha1SC8CD/iYDiUY20i7Z2KEAPgQ9HH5QeLUSMd4h789PWF7Vd2ytfvD6osU/FWAamqI6OsBQ8dgiteV1Xb7W9PtLd14M1LdBDD9vmhAxpOkhvvKmpA6aqPcq613eaglLYtcWRWMb9YZojyRsa5Up2vY1jJj0kksUXZf3DNBzSYfuErsrXObmbROTvtpTTzIcdKdo2E7IJ55Ms0QHhWQDLH38Y8gGt4KA+vY43fyxIybqs/UQjsE+XT5EkdHYEX56FwhxYH8V+HTsWrydZi1HjMsy1s79hLzF/xbz+BaVaYgda0XBRt9/p1DMyAswSc73NVhyXyK9cL5jkC5c5lyfe9BmiDceSk4ziSfjB5hCaZxfXmm7L949wchqtd3tgMWZLzlmLTMfk1fzsI9ecccMoIU2tGzAJ3b8BL+DoNpleU9hFIQSTf0emXYrdgmgDMAsHI69IYnMWUk2OeXyCpWq13r6n59oSXzkjaadKKFFAZQz4fzUYc4dOa+5WaioXZxUtYX6w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 11:31, Mathieu Desnoyers wrote:
> 1- the kernel needs to learn about quiescence of all CPUs (e.g. context
>    synchronizing instructions) when it does code patching.

There was also an attempt to "quiesce" the TLB invalidation IPIs. That
one means that the TLB needs to be flushed on the way back in to the
kernel as well.

There are a whole lot of moving parts on this one. :)

