Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 685AD606A32C
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 13:33:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=s9+loznD
Received: by kanga.kvack.org (Postfix)
	id 8791D6B05EE; Wed,  2 Dec 2026 08:33:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 829656B061E; Wed,  2 Dec 2026 08:33:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 716A36B062B; Wed,  2 Dec 2026 08:33:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 0EADC6B05EE
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 08:33:21 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 8881040186
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 13:33:20 +0000 (UTC)
X-FDA: 85499134560.15.7BF182B
Received: from relay.hostedemail.com (unirelay02 [10.200.18.65])
	by imf15.hostedemail.com (Postfix) with ESMTP id B06F7A0020
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 13:33:18 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796218398;
	b=ZOkG13i14NSpij7HrCcgqZ84TyoVOtw8e3edA62MQ4tWLDRvEvS2RyIPnq64b49n9k2lB+
	biYQrdMi7UfbNC5DISzvFPimZOPAYLanXOYApwGoLWfeCjgshgh2P+xNz2xwyjZvnA9Ive
	szq7uiiNY4jLmzQpoz2EyKEmUCqlDoQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796218398;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WeM1VafyU081F26uQua432FKgi3xVR7OO1ip5I2sLf4=;
	b=r3dzcaC1uPNYDvVh1vvbQle03/i6L9lG6pFxX8e1NwF7ICYkl4DgQAglUBYQSSAIGR1lOK
	8O1uhpSXSMbpfbXs2MMs2WiPRLvd8UFPhzDJYTZV+3FOJj2s1fSaG9cAA+9sFq3x/amrzl
	vy4WTXQXaydm3tZbtxmo30XJtHN91Ic=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	none
Received: from omf05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 0CD5D12032B;
	Wed,  2 Dec 2026 13:33:14 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf05.hostedemail.com (Postfix) with ESMTPA id 744D620011;
	Wed,  2 Dec 2026 13:33:00 +0000 (UTC)
Date: Wed, 2 Dec 2026 08:32:59 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: James Houghton <jthoughton@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro
 <viro@zeniv.linux.org.uk>, Arnd Bergmann <arnd@arndb.de>, Sean
 Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>,
 Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, David
 Hildenbrand <david@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo
 Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave Hansen
 <dave.hansen@linux.intel.com>, x86@kernel.org, Catalin Marinas
 <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, Paul Walmsley
 <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou
 <aou@eecs.berkeley.edu>, Madhavan Srinivasan <maddy@linux.ibm.com>, Chris
 Zankel <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen
 <dinguyen@kernel.org>, Simon Schuster <schuster.simon@siemens-energy.com>,
 David Sterba <dsterba@suse.com>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko
 <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya
 Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, Matt Bobrowski
 <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, Arnaldo
 Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>,
 Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org,
 linux-arch@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org,
 bpf@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-riscv@lists.infradead.org, linuxppc-dev@lists.ozlabs.org,
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org
Subject: Re: [PATCH v2 07/12] tracing: Don't read user memory without an mm
Message-ID: <20261202083259.6a20484c@gandalf.local.home>
In-Reply-To: <20261202023920.595207-8-jthoughton@google.com>
References: <20261202023920.595207-1-jthoughton@google.com>
	<20261202023920.595207-8-jthoughton@google.com>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX19MRORN6/8+1a4i4bqG8fwkcD3Xf0wZPEw=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=WeM1VafyU081F26uQua432FKgi3xVR7OO1ip5I2sLf4=; b=s9+loznDyGSJ9jaNFlatjjsk4X99OuMMP6j4/NUNAqYSoYAvLTmTbjavJu/QbqaLTmiKz5dXbyVBM+WcK1qEpOy8SYcQmdCeRwYG2CnQRGs6CknrmIzpb6VgMp2qm9NKVMKQZGPdmrNW+2/pdTlEwMF5RaEAOsB5yA13TSXSuMs=
X-HE-Meta: U2FsdGVkX1+mbVAGsuSbuB06S6ngxVQulKjCKCWIPlVBs0cDG38L9kzvXJaw12Qa5x+nqtumE00qPr35US20Xi9Fm72HsobkBMSUudPBic2t5cMrDBDDNr1X2nJb26PFtEvREJtZD5f5lYZEnRmlZ9JtVsOHNHjt2HQ9f0U9wSmHjxNhuVEqLSXMrwS1ckMYno/8VIs8JIMDk4wdL/sLx9Y8N/wdXy54q8UpAkcrtcsqR19uSJ2wEgIuu+NeJJucGMkZT1b3TFIo99qsKKE+cThxwmNJ/m8h1YFqmHbltlywUlhafVRQZz7UkMkrF+nDOZA/JeA84DOIsWAtJTFkVP2ON4YuN42y
X-Rspam-User:
X-Rspamd-Queue-Id: B06F7A0020
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_2 autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: wjwcywmq9iwj9aqj38o98qktfgds1ij8
X-HE-Tag-Orig: 1796218380-486511
X-Rspamd-Server: rspam06
X-HE-Tag: 1796218398-324502
X-HE-Meta: U2FsdGVkX1+RdCytqClf0ruDtKc+Cwwas8A8qYJy71gExJqAHB60LQiqwlqxQ6uRcajSVpiyTFtjUyKU0ka7ljU0n6mdCXmpw+E3z2DKePgPp4X3gYSF7xjMYZOgpaIZHarPdJ0LRfMCvSShgt238t1mV9/PY81foWAwLy27G9gyk293QEy2bL1W3sGxZtLFgL70oie1xiRsHfPx4sopnUtLdowk3Xf+DuwM9oa0U8Lo1nRzkA6TAReNsoauxlC1ulXMsVeY4fEQ/5GUnDaJaC+NM80tI3SiR4t2HXpXeyi1aZlnGPa5Lty+md1E/i+mtuL9S+btz6kue8NJn6kslzTrGeTL7axtDizS1CpMoDGpnVF6Vnam5rerR2hWznk5BnkBzpvRWgw1Wuygb9PwjJQhCMIsO92yQ6xu1hiuaBuDfsrfA3gRA/wt444XvDG5AA5E4Zuzv7UlY8QPBbmj88AFyQLinURhKaIp0ucPWG+hOsyWz/IMLwqc+0s9E3zVjSF/2mWA0uXp3k/abb20fM60jT7Z/qoMWiHbbkN64OCZkHNhdI4oyDj8uLzS3w2N9OK1zm+JzeON82ZY3NYYjA2PkdusRVg1plOELa8k6HjQk34ntsCBB7URAnE2qmNbk/uPJmsHW5GXAJeC1etTZj65Mx6+pseN5glQAr6JggGVdNLh/RGFO7tw+zmqBtbWn0V3RMVi/yZG8G/jf+cl9oK3HMRSGyHOJaWLWqs/EIfR2ps05fAf2qEdRyaKSl1ccFQHNciloFP2e8dPh3Zh5Yntd4yCF9hD2mbPNTOZuB/n0Uya78eiQDWV44Q4he98kWMptuJdNqa1J3k39BU40IuZwEoaIvja2gsHqtbI/iUfX27Pa2PgRNLLL/Oc2Qm5Jq0Pt/1mkUnWMPE+P20x8hd62FWr3jJbpoCNqmh4HGoPYa9n2wROsnMC0nmLkcDwErLwT3tGVVbWcf272FC
 Pa7CGVxO
 WJE0Ugi7UIJrDxsTCvW+tWbyQaOG+tAr0j7CyrnfBfxHqauiVVTQ4a1jhXYFXwwOdAY4sLw/cLcoQ/MATG3zP7mwN3BwLCI+q+uRDR8BsRTpwlog=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed,  2 Dec 2026 02:39:14 +0000
James Houghton <jthoughton@google.com> wrote:

>  #ifdef CONFIG_ARCH_HAS_NON_OVERLAPPING_ADDRESS_SPACE
> -		if ((unsigned long)str_val < TASK_SIZE)
> -			ret = strncpy_from_user_nofault(str_field, (const void __user *)str_val, STR_VAR_LEN_MAX);
> -		else
> +		if ((unsigned long)str_val < TASK_SIZE) {
> +			/*
> +			 * Synthetic events may fire in any context, including
> +			 * kernel threads, which have no user memory to read.
> +			 */
> +			if (unlikely(!current->mm))
> +				ret = -EFAULT;
> +			else
> +				ret = strncpy_from_user_nofault(str_field,
> +						(const void __user *)str_val,
> +						STR_VAR_LEN_MAX);
> +		} else
>  #endif

Instead of adding all these crazy checks, and then we need to play
whack-a-mole when we add a new one that triggers the warning, can't you add
a helper function for this?

	strncpy_from_user_trace_nofault()?

Where it can be used by places that do not care if there's an current->mm or not.

If you are reading user space for tracing purposes, it may be done from a
kernel thread too, and that's not a bug. It should simply return -EFAULT.

-- Steve

