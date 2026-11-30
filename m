Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 90DAB606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 20:23:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=nZzH+Pgv
Received: by kanga.kvack.org (Postfix)
	id B50656B05B0; Mon, 30 Nov 2026 15:23:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B289F6B05B1; Mon, 30 Nov 2026 15:23:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A3E4C6B05B2; Mon, 30 Nov 2026 15:23:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 4AF5B6B05B0
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 15:23:00 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id B4E2DC0C54
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 20:22:59 +0000 (UTC)
X-FDA: 85492909278.11.0091588
Received: from relay.hostedemail.com (unirelay05 [10.200.18.68])
	by imf21.hostedemail.com (Postfix) with ESMTP id DF8631C0008
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 20:22:57 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796070178;
	b=uTv10ATCtpGaYc/qT4tMcFyuFN+DjM0k1XqSPqQZ5X9W9ufAAL4/vIvFJtk/Pcq3jBcqoA
	A+RMixbV6fym8PHIT9lpAozP37bXvOaLD90XsR4SQYKMVPeRFfeqxg48uUm0ubYpaJ+bpO
	b9QrHVrxkuQfKiwTNG9ZMaJ73QorGIU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796070178;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vEc02ursxtqhhcMn3EhKFnXNk6Py0wSNKucpS2WHPCg=;
	b=HM6e3K+6MJEEWXs6fGTTTI48xYwTL7O+CWHJEv5RMWrSe+SIgbyh5c+6tr+lnwg2/0CLI4
	XzlB/70l3/nDLmjFH97yjHs6y1z6nvS/Z482EuC1s2KDsIEmKd4YskezoKb51I32S/69h/
	p6+0OHAtO/JCoEYaJYW6KVaYRAzuc0g=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	none
Received: from omf17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id CACF640B9B;
	Mon, 30 Nov 2026 20:22:52 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf17.hostedemail.com (Postfix) with ESMTPA id 1DBC819;
	Mon, 30 Nov 2026 20:22:41 +0000 (UTC)
Date: Mon, 30 Nov 2026 15:22:39 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Dave Hansen <dave.hansen@intel.com>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Valentin Schneider
 <vschneid@redhat.com>, linux-kernel@vger.kernel.org, linux-mm@kvack.org,
 x86@kernel.org, Thomas Gleixner <tglx@linutronix.de>, Ingo Molnar
 <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave Hansen
 <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>, Andy
 Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
 Arnaldo Carvalho de Melo <acme@kernel.org>, Josh Poimboeuf
 <jpoimboe@kernel.org>, Paolo Bonzini <pbonzini@redhat.com>, Arnd Bergmann
 <arnd@arndb.de>, Frederic Weisbecker <frederic@kernel.org>, "Paul E.
 McKenney" <paulmck@kernel.org>, Jason Baron <jbaron@akamai.com>, Ard
 Biesheuvel <ardb@kernel.org>, Sami Tolvanen <samitolvanen@google.com>,
 "David S. Miller" <davem@davemloft.net>, Neeraj Upadhyay
 <neeraj.upadhyay@kernel.org>, Joel Fernandes <joelagnelf@nvidia.com>, Josh
 Triplett <josh@joshtriplett.org>, Boqun Feng <boqun.feng@gmail.com>,
 Uladzislau Rezki <urezki@gmail.com>, Mel Gorman <mgorman@suse.de>, Andrew
 Morton <akpm@linux-foundation.org>, Masahiro Yamada <masahiroy@kernel.org>,
 Han Shen <shenhan@google.com>, Rik van Riel <riel@surriel.com>, Jann Horn
 <jannh@google.com>, Dan Carpenter <dan.carpenter@linaro.org>, Oleg Nesterov
 <oleg@redhat.com>, Juri Lelli <juri.lelli@redhat.com>, Clark Williams
 <williams@redhat.com>, Tomas Glozar <tglozar@redhat.com>, Yair Podemsky
 <ypodemsk@redhat.com>, Marcelo Tosatti <mtosatti@redhat.com>, Daniel Wagner
 <dwagner@suse.de>, Petr Tesarik <ptesarik@suse.com>, Shrikanth Hegde
 <sshegde@linux.ibm.com>, Dan Beimborn <Dan.Beimborn@qube-rt.com>, Pak Hung
 Vincent Chiu <pak-hung.chiu@qube-rt.com>
Subject: Re: [PATCH v10 00/10] x86: Quiesce text_poke() IPIs
Message-ID: <20261130152239.154d8f0f@gandalf.local.home>
In-Reply-To: <08791bec-73d8-497b-8bd9-4787d5325421@intel.com>
References: <20261127201221.434876-1-vschneid@redhat.com>
	<bd44c11f-6f2f-4b72-ad3f-a8a9af23c4c2@intel.com>
	<20261130124446.72136a89@gandalf.local.home>
	<75c1f916-5696-4ac2-8c47-5d44fa567e98@intel.com>
	<20261130135027.364e6272@gandalf.local.home>
	<85c2ea19-a274-4a64-b8bb-b30ba3b7ef55@intel.com>
	<20261130141551.48e2a4a2@gandalf.local.home>
	<cb598f55-5140-4ebc-a14c-aedb5a808b15@efficios.com>
	<08791bec-73d8-497b-8bd9-4787d5325421@intel.com>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1+oSAaOd2+c41tuGoJCVyXgje24/2OzivQ=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=vEc02ursxtqhhcMn3EhKFnXNk6Py0wSNKucpS2WHPCg=; b=nZzH+PgvABRd+dLiBzktoZH5qmL0BeO7yqxUkSb8qVFjn1SXEUb4+PILV2qJ7UPU/6UaVzMPnfqbwkJg/dH3cxv9b3u9++etS6OvATHvJ3CjPUGSUfovefxGVb2SpJSN365Qc4CmwqJhQwDhgZk+42Bw9jYZVaczj8d2QQJs7AI=
X-HE-Meta: U2FsdGVkX18q+B10flcqSRYKEADR7phEWy5yuPV+WMLgdIYsVHsT5Di8jVkNCJIy0eGDbScAK11H34sAODo8jzxbOB2voQXxp5Z/N0u1BtlAzdVp124+89/br9+rvpcwJIT/JrJ6jf5aq7ZYN3uGKz6zyMZAxEeTadfdBPn+1RWWiS19xtOV2tpiR+pHnwMJ8YX6bb9mDrXwhYNQrEZRa5N79kEYEs4ygYCQMyiGdkQCj5t/dWL9wtiMD1ZOCQ6tTW5mSvCdAIX4bmih3teaOyw+AM+lwm+cuuweI830Iyh7vaQWne0jf/+3GFjw6/vvv6Ke7T9fvt3nbaxe4pxab0H/oRKeSfurNB2RMu2AR0nPHg5BPW4b69uLmriadH1s2xSWumo/btU=
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_2 autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: DF8631C0008
X-Rspam-User:
X-Stat-Signature: pfb9w9hypwfstdx7souhgbbtcgsrctis
X-HE-Tag-Orig: 1796070161-420794
X-HE-Tag: 1796070177-510788
X-HE-Meta: U2FsdGVkX1+T1LLKMHR6955mqoe9FoLRCDRx6uYGfjUqtuMgHkNft2wBVceUFw7mOKXXgGLNT8WWrezxkubKf1s2V+/M40aVGEuv17jb+9KucS7IKD9c49cyehetV5k5odB/7Xz9QtZDeT5F9bC45qoKszKVwh1uKNSNjUWSGb2n6QI1z2nsWhF639BqiruCVm4cFUQKHXLnjFyii4a4fr5yFOUQJt4dEtHyR6KNhMSbakwuV0APaaX+qLJnRNKWctiCZkl5uufq5m3DPxi2lx2Wv3UJN3jzeQyVVvE6Abxt01NebbUFqCyA+pBeH1yEedBa5hqavOwA6mbepPVgPAQXnFVWoLJzJAEcIwfU9fhwynkZkphLDsCxrfSHzb4GeHptf7ckcINQUsyBdCtNJ0TXE5djhgiwMzIlHiGl8zLK/CFj+FdEDk+yMvMrhkbQlH1aW6wZxqFIxx/tvR37B85KdBvusxaz5RmQqD4mR4/MgPzn+h30oSuLU+Hr2eGgLswQyR0S9YwXYuN72U4ZHaLvqydpobS4HzUTHE4M0iPJj1IeVGipL0onuwFfzT5OBtbOEqCkXkL7urUT9537vs/j3a3jBMc5GopZJt9ZM1J4ZH84uelcwbn1hyVKSjnPFOCZz5dvO2V9Q5nYd8T4mnuR0t1W+JN9FKrnjQT+TqdsbFfvXmHjc7hnvyhlKObP9C+GGIkxvixR5m6ImQjHlVwvlu5e/JccyucmurF6XOkEa5vvh2j4FN9KYdEWchoRUCZkQK5pH9Y61CVRmyMeflqtd3YT9PYJuDdHh/ko00+I9GmpevydL9/vzKZWkgKuSr/Vy4jFgI3GaCMJpPErjPkUsTKDrNoH2q/jwY/G2Jipk9leLWUzqLJGIzJb/7T1cyb+CjshztDrVXHm5xc78ln24VZzC8jGSatdULxlgFGKGDTBnPuh/BV/xiTCg1GLksEFZYGgCOaGjMV34fO
 3Tt1NvnI
 vlDaQep/3hEO1Vukq0F4+iqZzZKbLx9gRjJmGSyZvGupFgnx//iOIvm6KmE3XkAyXFm9Gt3JxpcAc1Z5tWimB405MreWGYl88Af9VYCgbF2ambMrkajzihsXknUNxQbJpEUUvCXp3sCDU1PUTPunYW5K8n1c8MzIhkficvrOY81CfBeY//X8nuL8WmohDRkI1rcQhhnCDtgxgFiqEOc3jjMZx7e4TGhamGQfEn6CaCFIgyLqF95NLh0przDHIGQfq5zF8YNEEK4VBIKBxHLbgijzjBg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026 11:40:40 -0800
Dave Hansen <dave.hansen@intel.com> wrote:

> On 11/30/26 11:31, Mathieu Desnoyers wrote:
> > 1- the kernel needs to learn about quiescence of all CPUs (e.g. context
> >    synchronizing instructions) when it does code patching.  
> 
> There was also an attempt to "quiesce" the TLB invalidation IPIs. That
> one means that the TLB needs to be flushed on the way back in to the
> kernel as well.
> 
> There are a whole lot of moving parts on this one. :)

Yes, and we have an awful hack to get around that one. As vkfree will
eventually trigger a TLB for all the virtual addresses it needs to clean
up, and reading the proc file system causes a lot of vmalloc and vkfree's
to be called, monitoring the proc file system from the house keeping CPUs
will eventually trigger a TLB shootdown on all CPUS! The nasty hack is to
delay that until *after* trading hours have finished! :-p

Yes, we really rather have what Valentin is proposing!

-- Steve

