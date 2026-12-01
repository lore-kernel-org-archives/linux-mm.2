Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 152A5606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 18:41:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=d5OVoIjf
Received: by kanga.kvack.org (Postfix)
	id 2D4176B0690; Tue,  1 Dec 2026 13:41:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2AB186B0691; Tue,  1 Dec 2026 13:41:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 199FB6B0692; Tue,  1 Dec 2026 13:41:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E9BBA6B0690
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 13:41:39 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 84499140EE1
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 18:41:39 +0000 (UTC)
X-FDA: 85496282718.13.1F386DF
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	by imf23.hostedemail.com (Postfix) with ESMTP id 3AA4C140007
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 18:41:37 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=d5OVoIjf;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf23.hostedemail.com: domain of vschneid@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=vschneid@redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796150497;
	b=xwo+B3SWfS/Xi1dfkwbuJHAVp7EYKfhnQxFVogw1GSv4wkSaqJZouHcb0yjzPvdI2ZuQTR
	doRhIT1A2rN5VhxQxgl6aULSUSD2prTuVkD8rauo+oPqgbPbc9Jzbr+/0CaO42N8VREeFW
	VxI/1d9BW7q+3+3Wo+pSCrwGnnrtAps=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796150497;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=p6Qgteh3JDstmBYI7dkYh2rsy2T9DeDAueGiade/240=;
	b=2dqhl3yMdNaTfUHS3h9789Xm7DqhzwmpGPewVAkZwka7muHBdpvuQC1DADXk8ppP/gvNiP
	WWbPBohDCD0POMxBEdifYcExN64yy8aq3Cz8IDFDbXkrEZw6Y2WlLzPbGiEfLpHb/LCuYu
	oWMZWXwDYCW1ppTiU846Y0V6lyfwz5Q=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=d5OVoIjf;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf23.hostedemail.com: domain of vschneid@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=vschneid@redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796150496;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=p6Qgteh3JDstmBYI7dkYh2rsy2T9DeDAueGiade/240=;
	b=d5OVoIjfFDeRzwEDnnIsCX5tccEMVnCMjYL9HZCCi8oOBes52PjyNH7Mt/u+c/y0mPkStz
	Bebiste6fX83f7Kvj5BhW+/V4iEvDBAd511CKnYa1Myy2FroFWC44Px+AzHPDHz+H7GWeD
	72Ia1JXvxi7bgxCqY4s7KCWdm0+9eeE=
X-MC-Rep: binary re single
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-16-OadxES86OCyCIwb3qZWCSg-1; Tue, 1 Dec 2026 18:41:34 +0000
X-MC-Unique: OadxES86OCyCIwb3qZWCSg-1
X-Mimecast-MFC-AGG-ID: OadxES86OCyCIwb3qZWCSg_1796150493
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4c42d1a8d38so1647285f8f.3
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 10:41:33 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796150493; x=1796755293;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=p6Qgteh3JDstmBYI7dkYh2rsy2T9DeDAueGiade/240=;
        b=E8kZjAuGM/dsGb61kYUqKvoDXaPUmlqJ2ayllnlx0CA1WF34io9gkhsyTH/7dEoWYN
         UBzSO2uHFwo9jEGcHNQEFJJ9uJFcsjvSvCDuLsoIAIK7CL7kaSqWiwF+ontyWHmhnBXl
         x4j94kw7hRIg389VkDqTaVItWdKIT9gnvSsrZCINvVvJsbQWGdnqLtI2gCNKWrKawngs
         seQ8M3NNfdNtEil7bbwT0v1OjtM11d2AzVM/I7VFPiaitOqns3Bcc6duRgKBPXVoZsrf
         qj+KKH+VmcC+mbp8+RdI3FS9DhNY3+3wXNCOdRaNY3nX28M3ozCkfGuhtltpjVsbxItF
         dhYw==
X-Forwarded-Encrypted: i=1; AL+hErENINlV5Iobg2pYxQs4Z0hOv1Cv/blTvXcDpypIP+TALWYHsSEYyYmvMLcfZ/Dnbjude3zC8eejdg==@kvack.org
X-Gm-Message-State: APuU4Z/7+ZYs/hovsI8UuIGzTdgds2HuOyiidT4APazmAKnGQr0KTfKD
	llbYSzc5mq3E80CJ8V9/Zkz0lWxWp2k+u/57Up0KVjdhW+QqL08aUI+uE4cY11mToFMwnX1NI7G
	/rspY+t50t+3K7XNfn/gfnXzhWD3ElNkDa2kY0dlf1/G/NkSxiA6n
X-Gm-Gg: AZFdTZfv+FDGpqI4swB4QJRYQdSkXgYFfUMJHe5sf0RyC+5WJLxjFQ5tc1/BnCin9S6
	F+7r18SRs1MQPrTPTXM6YzR8ZIzCyoz9BAYDZRM4axCeL0M/1ZYxybQydAZcpzJwZ+86YoFjkCU
	Qp2D6qA3rjruMOA/xScAXekHtOas3g33KkyxBEvEhvuVUGcn2fB5RWwpsB6iLGGYHVHCJoPiGtM
	dEnDN+94FaUe2wx3wFaOI3ifkDvSw0n/CApVB7kK/CdmeqpkehTItLvPDysizIFhEhlaUBiAtcx
	bYvHZSqu9L3lWRpDZL73IacxayQ3UeJ75NW+8kmuSIPVBBda/Sb+Pc5GDAjD8f4suo0ikYWXlyg
	0VsVry8EJN0dodXGuitR+zEmvy2ukGlOM7CZdb99dLYdRYnN4MaaCJZNC36Plki6QU9ds7fW6Ca
	jGeLk9R/QojTVKu/XLm4zsRyCMj7ebE7XfhA==
X-Received: by 2002:a05:600c:3b1d:b0:4bb:6991:2330 with SMTP id 5b1f17b1804b1-4bb8881a890mr787677025e9.22.1796150492750;
        Tue, 01 Dec 2026 10:41:32 -0800 (PST)
X-Received: by 2002:a05:600c:3b1d:b0:4bb:6991:2330 with SMTP id 5b1f17b1804b1-4bb8881a890mr787676705e9.22.1796150492387;
        Tue, 01 Dec 2026 10:41:32 -0800 (PST)
Received: from vschneid-thinkpadt14sgen2i.remote.csb (213-44-135-146.abo.bbox.fr. [213.44.135.146])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9846sm1196474545e9.11.2026.12.01.10.41.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 10:41:32 -0800 (PST)
From: Valentin Schneider <vschneid@redhat.com>
To: Peter Zijlstra <peterz@infradead.org>
Cc: Steven Rostedt <rostedt@goodmis.org>, Dave Hansen
 <dave.hansen@intel.com>, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>, linux-kernel@vger.kernel.org,
 linux-mm@kvack.org, x86@kernel.org, Thomas Gleixner <tglx@linutronix.de>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave
 Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>,
 Andy Lutomirski <luto@kernel.org>, Arnaldo Carvalho de Melo
 <acme@kernel.org>, Josh Poimboeuf <jpoimboe@kernel.org>, Paolo Bonzini
 <pbonzini@redhat.com>, Arnd Bergmann <arnd@arndb.de>, Frederic Weisbecker
 <frederic@kernel.org>, "Paul E. McKenney" <paulmck@kernel.org>, Jason
 Baron <jbaron@akamai.com>, Ard Biesheuvel <ardb@kernel.org>, Sami Tolvanen
 <samitolvanen@google.com>, "David S. Miller" <davem@davemloft.net>, Neeraj
 Upadhyay <neeraj.upadhyay@kernel.org>, Joel Fernandes
 <joelagnelf@nvidia.com>, Josh Triplett <josh@joshtriplett.org>, Boqun Feng
 <boqun.feng@gmail.com>, Uladzislau Rezki <urezki@gmail.com>, Mel Gorman
 <mgorman@suse.de>, Andrew Morton <akpm@linux-foundation.org>, Masahiro
 Yamada <masahiroy@kernel.org>, Han Shen <shenhan@google.com>, Rik van Riel
 <riel@surriel.com>, Jann Horn <jannh@google.com>, Dan Carpenter
 <dan.carpenter@linaro.org>, Oleg Nesterov <oleg@redhat.com>, Juri Lelli
 <juri.lelli@redhat.com>, Clark Williams <williams@redhat.com>, Tomas
 Glozar <tglozar@redhat.com>, Yair Podemsky <ypodemsk@redhat.com>, Marcelo
 Tosatti <mtosatti@redhat.com>, Daniel Wagner <dwagner@suse.de>, Petr
 Tesarik <ptesarik@suse.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, Dan
 Beimborn <Dan.Beimborn@qube-rt.com>, Pak Hung Vincent Chiu
 <pak-hung.chiu@qube-rt.com>
Subject: Re: [PATCH v10 00/10] x86: Quiesce text_poke() IPIs
In-Reply-To: <20261201125524.GO2668804@noisy.programming.kicks-ass.net>
References: <bd44c11f-6f2f-4b72-ad3f-a8a9af23c4c2@intel.com>
 <20261130124446.72136a89@gandalf.local.home>
 <75c1f916-5696-4ac2-8c47-5d44fa567e98@intel.com>
 <20261130135027.364e6272@gandalf.local.home>
 <85c2ea19-a274-4a64-b8bb-b30ba3b7ef55@intel.com>
 <20261130141551.48e2a4a2@gandalf.local.home>
 <cb598f55-5140-4ebc-a14c-aedb5a808b15@efficios.com>
 <08791bec-73d8-497b-8bd9-4787d5325421@intel.com>
 <20261130152239.154d8f0f@gandalf.local.home>
 <xhsmhh5gxntnh.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
 <20261201125524.GO2668804@noisy.programming.kicks-ass.net>
Date: Tue, 01 Dec 2026 19:41:29 +0100
Message-ID: <xhsmhbj74onc6.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: Uh6knsTZA7ueh2CTjRIoT8RuOcdZ2cq__G3hh2YmCFQ_1796150493
X-Mimecast-Originator: redhat.com
Content-Type: text/plain
X-Stat-Signature: 4st4rzyqu6iospys86yruzpcmnz7hcr6
X-Rspamd-Queue-Id: 3AA4C140007
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796150497-687254
X-HE-Meta: U2FsdGVkX19wO9Uj/lbgGL1vj0ROXbnbM6jTnd9YSSlcroDvkRVsQnUNFtKqyr73ZWtSxZpBQwfbXlE1p3Ft54LAPRnpkZXAslIk9kjuG90T6lhArMh4lsgw8KVraLSTQghly+YoGblgDN+UJeSzKhTvcsP9o1Anj/RWeThsf8/E41p3NvSQ0zmnqUnfETKFMf6zPDnaBK5Fa8awfIanHLzSWZwWwARm6d1UeX/cFAp6PWN8SWaU7OPkPcWzAxF1QgbTQCQiUIjceTi+ET0lacI1yOvCIzvO+zSLOaNmzUl9h6ht6GOfPzVsaO5PNoMDDHzwDrTrYOgIh2pCl9s7dxP2zLzLFLOGJYWCmPbgSOAczuNipDM155OdPI/HBsFV0PCq66doHO39mTMSI8ozuquRN/qPlemF7ilGw5aF8ljnxv62vDReWftlvuTmHdjwkRPEwkkLac1kjsmKguO3pV1K71ojwjLDxM+xwt6YaDA1kyvvi3IpYHwrAmDL4bYo+CJPtOhAmsizzKYxdqakgvhJyEws4wtmYdT4+tf9+tGA0sr7y7OFszPvi23FMNP509Yz/DUhPsyXQU8oANhLN0C9td/udMCsWLimDAmO9NyC7jvr5ZVC+N0gzUKstnE3in/Y2srWsXSwWM7ca2vCI7rZovQw0016vcbj00S9PRkF5IxSfDI9rwuKYFU/M1NMEoKkUIlhF6wQ6R3rHFv+AGTS3cwYPF35rgV3iRz7Q0HXXkxtBM2pVFj0BSVMWy18cLNtL4lMkamD1kXeRx9Z4e03wpSggLCnkyCT05ee4UwCItQ2ukPkhAr/cZXTQweLkyssMoDx7LB8Yd1fMwDJwCS9Ui6znma3q3CTIvkdryTB96sWtXFGgvc7QXw00v1bzw74Qq4A6ipJ4Byc2T7Fo5kCmoDqS+GUwpZD1SGPc13SpEyfryJy2xGjmzZ7X4m8j9mYz1xu8WW/TDUQTQu
 s3l2xZDO
 abxLPWfvQDpRMcf7R1mKzccek2fAG0I8aKQ+nwnN65YyfFdcHyX2CeIgBD4VBBl/4OYPGinKPbNCyik5pRcmGQDEP545NtatzLDm9R2I2RZdX+5QrlXDIcgZnGVKn6JD0jDbYzUDzizNA3LjEEY0EMJV0KpujEMmV/oWFiHyXoAYz9i/y+coQ6r93Jt/JKMCg+6/s0ViuWXmpYze9iqsxGrBUfAqzI0fORg2dvb4Iy8/OOlIq5dDdUTp4rs8Rwv8Z1813v4A7tHWqnOAMi38JzRHaIicFXle+9CK5/gOheuUo7Macz8iofiOiN3+u2JvR+i/tiM3XrKsl8yJ4ndCbMn6QbXzwrx4tXXqOWJBTz6lj0wPvOIiCQDlGQer5DUM0o3vYaZb7p04iC6Et+9SpU4kqW1CiyigL7u6g457Uf5UcKqNc5eJulPHrTP8wfzbwd5eyWYZanuwNkgJgSGEP+u91AF9nBHb1N4avO2R3WT1eTDH1XS3Vf0kykqvwpddyG+x0LaAtxXIE8xeO4EdSS21qgi8I/Ny5tGIDjbzXhK51wrMGkTy7rX/Uzc3GDliqmT0cLzgYuFv9j97jIR49hHtklKCtij+0MkSXyA7g4quwvMhTzokmvXER9QyfGtnUw0cTAhmbbfSsT8FmC1YEcxyTKXNYCb6zD5zs
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 01/12/26 13:55, Peter Zijlstra wrote:
> On Tue, Dec 01, 2026 at 12:10:26PM +0100, Valentin Schneider wrote:
>
>> The real problem is those (kernel) TLB flushes. I found no way to
>> check/validate when/where exactly vmalloc accesses can happen in the kernel
>> entry, so the only sane approach was to have the catch-up sequence (TLB
>> flush) happen exactly when any vmalloc becomes possible: at the kPTI CR3
>> switch.
>
> Right, so the task stacks are vmalloc. So since you didn't qualify what
> vmalloc accesses are problematic, it is pretty much the very first thing
> you touch.
>

Well AFAICT it's quite often the task stacks... At least anything somewhat
fork-heavy on the HK CPUs will get there.

> On 'legacy' IDT systems we do that trampoline stack thing due to PTI;
> however:
>
>> All of that ugly ASM code is to pretty much reproduce context_tracking but
>> at CR3-switch level. If we can somehow validate/confirm that we can live
>> with stale vmalloc entries down to where ct_kernel_enter_state() happens,
>> then I could have this all be tied back to context_tracking() which was so
>> much cleaner. Unfortunately from what I understood from Dave regarding what
>> the CPU is allowed to cache behind our backs, it's really not that
>> straightforward, nor maybe even possible.
>
> all of that ugly CR3 ASM code is totally unused on FRED and as such none
> of this will work with FRED on.
>

Bah, I had dismissed that when looking at the NMI paths but now that I take
a proper look at it yeah, FRED gives this the finger.

> Realistically we will likely live if you do it from the normal context
> tracking code (you done that, it worked), but yes, tricky.

I don't really know how to go about this; yes technically this survived for
a few days of soak test, but the moment it explodes it's going to be nearly
undebuggable.

And that's all going to be hardware dependent, so even if I find a customer
willing to soak test this for a while, that's no guarantee it'll also work
on other setups.

