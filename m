Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 815FD606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 19:16:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=NTMvoYPW
Received: by kanga.kvack.org (Postfix)
	id 898DE6B05BA; Mon, 30 Nov 2026 14:16:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8227D6B05BB; Mon, 30 Nov 2026 14:16:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6EA046B05BC; Mon, 30 Nov 2026 14:16:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 46DDB6B05BA
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 14:16:12 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id C55BE1C4624
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 19:16:11 +0000 (UTC)
X-FDA: 85492740942.27.9DDB1F3
Received: from relay.hostedemail.com (unirelay08 [10.200.18.71])
	by imf31.hostedemail.com (Postfix) with ESMTP id E0DDC2000B
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 19:16:09 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796066170;
	b=4PmHF9RIVXTb0XgU7ip8Kr0iGkp8TP2XgeGPMqk05PmPdH9Ogfs4KJYP8xKioIk6GjEuqk
	ein2kKpYWNYPv3q2XbkrrEdBihyc0IY3RVPQjjaF63mNc+9WhuV8DEYSNYLvkbo1zyXp8L
	tLb3vb2ASW/muiFexqvt1vYEDFQgkks=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796066170;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=52Z3feUEd0DMzibho6xuZoUCNCttf35OPLdp0uOSxaQ=;
	b=l+lQ2eo1L9kY+G7HuBfq7JTo3uPuxGCqqG0rDfk1wKYj6wJ3uS77Fs4eu17OFOOtOrm29R
	xNQa2TmQet+eaVSQ8mDF3rEKaUZlYIHdKUVn2lnsbBuLucel5LmufePcHvxALe/Ch3Y2s6
	4LzCAuFeHLFc+eEhJU9onCv0PaxdeO0=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	none
Received: from omf03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id E7BAA140B81;
	Mon, 30 Nov 2026 19:16:04 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf03.hostedemail.com (Postfix) with ESMTPA id 4D80B6000B;
	Mon, 30 Nov 2026 19:15:52 +0000 (UTC)
Date: Mon, 30 Nov 2026 14:15:51 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Dave Hansen <dave.hansen@intel.com>
Cc: Valentin Schneider <vschneid@redhat.com>, linux-kernel@vger.kernel.org,
 linux-mm@kvack.org, x86@kernel.org, Thomas Gleixner <tglx@linutronix.de>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave Hansen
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
 Uladzislau Rezki <urezki@gmail.com>, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>, Mel Gorman <mgorman@suse.de>, Andrew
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
Message-ID: <20261130141551.48e2a4a2@gandalf.local.home>
In-Reply-To: <85c2ea19-a274-4a64-b8bb-b30ba3b7ef55@intel.com>
References: <20261127201221.434876-1-vschneid@redhat.com>
	<bd44c11f-6f2f-4b72-ad3f-a8a9af23c4c2@intel.com>
	<20261130124446.72136a89@gandalf.local.home>
	<75c1f916-5696-4ac2-8c47-5d44fa567e98@intel.com>
	<20261130135027.364e6272@gandalf.local.home>
	<85c2ea19-a274-4a64-b8bb-b30ba3b7ef55@intel.com>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1+TCJW8c+4vmoesf1J3LuPylkWR5rfIjF0=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=52Z3feUEd0DMzibho6xuZoUCNCttf35OPLdp0uOSxaQ=; b=NTMvoYPWDRiwGxLW9VBg0cY4uar44mInxUPfvgft3FZmWXmBhCshAttGmncM2VCyZdWtCGJtDWK5NmJvahw3tAwl5kan2sQcEiUQU61XlcW02m75q7jdoEfqpuyAPFA2fbC0Jwrg9rrMc0Vk9vM/4LPIzMDkjqkqY73fAxSwcnE=
X-HE-Meta: U2FsdGVkX194ZA9RA/LTTaruIij7Nnq45NLoRO9mOBNu5W9uPFZCEMn1HMm4v/OcNoTSAhFkXftCs0IavnkwwHnCF3KNfEi0yOZ8B+qeQ/dKQlJfNgi9c6YAfY8fOWHZUraCpUwDGv9nCUXZvG8kfM3MQwdAAiqwUbUsBaprfn+O60z0CcYJUBk/S6SgaWpXpXqY4iHByZb/ZIo4/gQgapWZHyIatM2vcWJ8TCNYXXgqV+sTqb1PEhnHJh3Adi5sjinsL2Bfupb7kxU+RySTSBz58RJ1UCEtt8+rme8DutCE0vtIRGTt14ezClSA3rR2iQkchaslfKi0hUtKHw2b6zG/en2zGbux
X-Stat-Signature: n1q5axrkj4cwtqgd7jkt6ruim3qsiei1
X-Rspamd-Queue-Id: E0DDC2000B
X-Rspamd-Server: rspam06
X-HE-Tag-Orig: 1796066152-774886
X-Rspam-User:
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_2 autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796066169-738717
X-HE-Meta: U2FsdGVkX19wd22yiAgb1ev36YjmNf1uQVVAcETGAc9VQjL5qIZqf4I7Y52lOZB4dY/ojrncSFqCXzA4wTnLVONZi88/y6kEaXhpavMZXlCOx+aNoGLt6JsJZP/3ObzC/Lio8YRla59hZu9lKfuT1ABNtfatBNB3sXSslz54s7REOWz3aZa/v+nfEXSs7Ej0AtUYBOS9B6e+GBjnLxnNe7v/VHas4pg+K5FxTRMosfKA0GG/n1ZyqsZ/Xo3lOuXEt0455McnTPHYCfH5Cxz1oCKEH3d9AEhJtWGcXAoCWuAmOG/9Y8YdiONIXb2YbUx3Dv1gc4QSCjROia2u6Ayw1GpRw01ZWGG6xbjP/OEvC6scP6hVeL/8ZGMuAuHBTs932YcBNxIYO+/SU07zd6Z7MQ9c7wUfqQ3im1JS88yqbkZ+PNq+eVtTSft7mkcGzo4G0FNyy2JnPTp/yHXaTIMt4foZ/PBLWHn27lvVkvfiv2E0IscnFyE+KjUXs5dPY3lR6TQ692gx6dD/4lvV9l/1fLO8drqRGHJazVXWf2sckTFIeS4lUDY2aFmKaexhXUmgLZD5ba+pHtzU0ELq/PsXuk6o4XpeUMPJOrjb/yMb9PYSjMruSQtvW6KmYGtFOeEJAi+fJkLRiixmROiZo4owIMpbQP1EEA9qkpuYPAWuKzEHCtKv0vrP5PS8nzEtoE552vYcNMyR53uEEZYDv2wRG1qHEox7pBdZGkEVfsXHft6nzCdGIWzwNNvaMlsfcAmlBJhb7GfBLTlji3y9zxI9WMEPnbAurHMmPA5tG6Zfah9ln2g0i+IOWIo+AYYoMGQXg2BrURA3PmTbYOyslip50k6n4m2j6Y7HXGX5wWrTguRE1+PX6DRMn2hutcR3v2uCro/40OPYKIKG/Njq+DOKTmwCnlynyPbPeFbI0glvKnqvm4xKc/SpUkeMiTwI00Le0VUCM+fwSt0ju/PZmfm
 whBIA9tK
 93Kc5IycEGLI1lDm0Z7uErW9NpIktVNv5ptShpMIUlhiRUxWRwF1CliYCbH7OsE1QdELujgp1bEtVJ02giEtPueJcC1pg0Xr9tuy+X5kUWx8kDPsfQBtdkFxButyMg9YWpKTuyER3qm/nPrdonhteh0RLh6XYepgWmHIIP0FOP+lAp2ATe1RYn1oPPZwG4Y8iSPlb1WbLJetSCWd2sFfNimidh5OGcLqBM1WS
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026 11:04:24 -0800
Dave Hansen <dave.hansen@intel.com> wrote:

> On 11/30/26 10:50, Steven Rostedt wrote:
> >> A. Get a Meltdown-free CPU.
> >>    Pro: Simpler kernel maintenance forever
> >>    Con: Lots of otherwise-fine CPUs can't avoid the IPIs  
> > I guess my question is why does a Meltdown-free CPU not need the IPIs?  
> 
> Oh, that is a good question. I was forgetting how this thing actually works.
> 
> I was wrong: meltdown-free CPUs don't get to skip the IPIs. They just
> don't have to worry about the per-cpu data structures being unmapped
> when they come back in to the kernel.
> 
> But there did end up being some substantial complexity with the per-cpu
> variables to make PTI work correctly. That's the part I was reacting to.
> 
> My overall reaction is still the same, though: too much pain for too
> little gain. There has to be a simpler way to do this.

I will say that there's a big demand for this in my new industry where we
run most our work in user space under NO_HZ mode where people get really
upset when their applications get interrupted by the kernel.

Without this, just enabling tracing (including perf) on any CPU causes a
big disruption to the system.

Maybe there's a simpler way to do this, but this isn't a niche market. It's
pretty much all of the financial industry and likely other use cases as well.

-- Steve

