Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 98F8C606A32D
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 17:21:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EijOwBHb
Received: by kanga.kvack.org (Postfix)
	id C2ACF6B05B2; Thu,  3 Dec 2026 12:21:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BDB626B05B6; Thu,  3 Dec 2026 12:21:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AA25C6B05B8; Thu,  3 Dec 2026 12:21:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 37D546B05B2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:21:19 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id BD6EE1403CC
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:21:18 +0000 (UTC)
X-FDA: 85503337836.18.92807E0
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	by imf08.hostedemail.com (Postfix) with ESMTP id 497E3160011
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:21:16 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=EijOwBHb;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf08.hostedemail.com: domain of vschneid@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=vschneid@redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796318476;
	b=sw9ShibrImCL+Hk/XWtE+oGoJ8O/3hIVZimq70lk05ws82INcnT1kHpTgikUBuSHPL0NMw
	VEsFCor2oZsbK/sX8xCuEfefmn0hJG4IZ8/6ahezHLw8CJETUb5RIYFSVo3wQBcMtSCarA
	JdrYVlSk5WrfAbKC3p2R+KeCmxg/KoE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796318476;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LVoU+AOnRdv7PCPWYb0CTP1ES1wAFCG9HXbIIm8TQmk=;
	b=ZyqwSK8Lu6T7dsrojMnN+4ckaWeLf8jj6WFM9o5f7Zb8RhUNBXVFkFJ7ZWPJpllUXoTBpX
	LFP0gcqiCuvneHQ49ih1Gnfos1RKvyVRS4adb19ml7IoE7B87jrgcRwoC5r36TzVnE4O3H
	3yMGH00zIBHYEZ0XFLwLlGic+ks02+k=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=EijOwBHb;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf08.hostedemail.com: domain of vschneid@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=vschneid@redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796318475;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=LVoU+AOnRdv7PCPWYb0CTP1ES1wAFCG9HXbIIm8TQmk=;
	b=EijOwBHbFCZ/4pjuYfTlwoPxmcvpZjZiQP2kGp8t5cgUi9aX79Dwa3s1stqFkJWkHcdDAy
	+EOKDUMHOzg/b9/X478t/pr95phZ0fri7hUSosZJcMxbbcKJzoJSOIJShCk/Eyt9dw36gU
	4XMA6pEcYG1R9WnHL8mz67m/IPbhqY0=
X-MC-Rep: binary re single
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-491-kx1HRLqQMjytFbtcS8w5TA-1; Thu, 3 Dec 2026 17:21:13 +0000
X-MC-Unique: kx1HRLqQMjytFbtcS8w5TA-1
X-Mimecast-MFC-AGG-ID: kx1HRLqQMjytFbtcS8w5TA_1796318473
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4bbc86e1eb0so85295f8f.0
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 09:21:13 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796318472; x=1796923272;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LVoU+AOnRdv7PCPWYb0CTP1ES1wAFCG9HXbIIm8TQmk=;
        b=wlIICagujcjPITrUS0lQ/J5aUuSBzm6pm6qMp7OQVVIwKaQ7vy3nRJjx+4ED+mAWgW
         C/EzmBOtJsdrOuux9z7SYWNOV4NQEolSw5EdTLyulFRUYDm3+Xu6czOzFUCVdHb13A0K
         OcwrQtuMQoVC0EB2Obizwedd+iEPpNhnov6up0drSgfdlJqWHCGP2MvvhlU9uR5CP3CG
         SAdLd8+eCi8cC8z4zqd718x91r75YDeW/xco7HuIGAiLVW+PnO62WabZel069bF0MI0Q
         G399vSyT0W92vECHOpS9xH7r2mpmabuxqlNgFX4xpCnxSuoJyQ18SemZNpe49OGR46lL
         ZlVQ==
X-Forwarded-Encrypted: i=1; AL+hErGmtc9wOA0Tj2jLALq96JIwR2Zly6g5CX/5Tkp+3nhtB9wYDBt2AZG72IVYRM5IEk/ClPLD7e+pTQ==@kvack.org
X-Gm-Message-State: APuU4Z/CVlEa1ojq6sHaEnegTW4P3ZzRg8SU35FNR/Uphoo6vGl9m7SR
	YC0ruoGBj6EOe8ALrwScvefozQX0iPmcro4N1a331C8+HQZn3gposrlSpd7eEm3ke0dJy5fywGs
	T4Bjftsv/HAvfOsnTJx9zq7/2Rdb44iSle5KEjR8fcJ0S1CY3d/Oa
X-Gm-Gg: AZFdTZeyO0xhsbj8Xb1DsObFkL+aFcTpRIWc9EKu24ecG3ybvW+UIWVH0JPe/rZvj6x
	/MImQpn5ir5rMiG+wKMayNHempun+S3NCTGwJRGAo9RCS/Ihug3qroV1/qM7VCb0GgDEOyqPJ2P
	U4jj2OC1vHpLp3b3PyO/QlF91GmU1S9vWK47dFM+K1EV+kszZWpesc8k407oOpVVRDT/RlSmLyo
	XwPohb0Mm7TcCzzNNict44C/eJhXV52oypVGamJiEafOpo7nP3+PVtUGZPMpJLUkbXsWRqlDkmW
	/zZX8l0bYMRZOMJr2iZYPNpKbjFhlMAkQ9pFbrwZUT1CiCy/221JGDqwBUb+N1hrvQckMexsGk0
	OO07AsRNY9olKbbjflpfqxHJ773LPYKfz5TgZBDZWexpDxlTkR/9/LrTDTvLFOHQn887/hDySen
	wDfJ0aNkIWnrC48Hx2QKnMK/7JM5OZph/C5Q==
X-Received: by 2002:a05:600c:64c7:b0:4bb:68b9:f610 with SMTP id 5b1f17b1804b1-4bb887ffee2mr831436025e9.9.1796318472477;
        Thu, 03 Dec 2026 09:21:12 -0800 (PST)
X-Received: by 2002:a05:600c:64c7:b0:4bb:68b9:f610 with SMTP id 5b1f17b1804b1-4bb887ffee2mr831435355e9.9.1796318472042;
        Thu, 03 Dec 2026 09:21:12 -0800 (PST)
Received: from vschneid-thinkpadt14sgen2i.remote.csb (213-44-135-146.abo.bbox.fr. [213.44.135.146])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906e4ce6sm794522955e9.4.2026.12.03.09.21.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:21:11 -0800 (PST)
From: Valentin Schneider <vschneid@redhat.com>
To: Andy Lutomirski <luto@kernel.org>, "Peter Zijlstra (Intel)"
 <peterz@infradead.org>
Cc: Steven Rostedt <rostedt@goodmis.org>, Dave Hansen
 <dave.hansen@intel.com>, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>, Linux Kernel Mailing List
 <linux-kernel@vger.kernel.org>, linux-mm@kvack.org, the arch/x86
 maintainers <x86@kernel.org>, Thomas Gleixner <tglx@linutronix.de>, Ingo
 Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave Hansen
 <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>, Arnaldo
 Carvalho de Melo <acme@kernel.org>, Josh Poimboeuf <jpoimboe@kernel.org>,
 Paolo Bonzini <pbonzini@redhat.com>, Arnd Bergmann <arnd@arndb.de>,
 Frederic Weisbecker <frederic@kernel.org>, "Paul E. McKenney"
 <paulmck@kernel.org>, Jason Baron <jbaron@akamai.com>, Ard Biesheuvel
 <ardb@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, "David S.
 Miller" <davem@davemloft.net>, Neeraj Upadhyay
 <neeraj.upadhyay@kernel.org>, Joel Fernandes <joelagnelf@nvidia.com>, Josh
 Triplett <josh@joshtriplett.org>, Boqun Feng <boqun.feng@gmail.com>,
 Uladzislau Rezki <urezki@gmail.com>, Mel Gorman <mgorman@suse.de>, Andrew
 Morton <akpm@linux-foundation.org>, Masahiro Yamada <masahiroy@kernel.org>,
 Han Shen <shenhan@google.com>, Rik van Riel <riel@surriel.com>, Jann Horn
 <jannh@google.com>, Dan Carpenter <dan.carpenter@linaro.org>, Oleg
 Nesterov <oleg@redhat.com>, Juri Lelli <juri.lelli@redhat.com>, Clark
 Williams <williams@redhat.com>, Tomas
 Glozar <tglozar@redhat.com>, Yair Podemsky <ypodemsk@redhat.com>, Marcelo
 Tosatti <mtosatti@redhat.com>, Daniel Wagner <dwagner@suse.de>, Petr
 Tesarik <ptesarik@suse.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, Dan
 Beimborn <Dan.Beimborn@qube-rt.com>, Pak Hung Vincent Chiu
 <pak-hung.chiu@qube-rt.com>
Subject: Re: [PATCH v10 00/10] x86: Quiesce text_poke() IPIs
In-Reply-To: <xhsmh8q28nevu.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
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
 <7b67ffed-23da-474b-ab62-f9b87fb61a15@app.fastmail.com>
 <ac3844d1-dd44-446d-ac02-1eb087bd26fc@app.fastmail.com>
 <xhsmh8q28nevu.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
Date: Thu, 03 Dec 2026 18:21:09 +0100
Message-ID: <xhsmh33senuuy.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: JO72moJBpzlRFcAxCMOlq5d1UUcysLodMTGRahXV-1A_1796318473
X-Mimecast-Originator: redhat.com
Content-Type: text/plain
X-Rspamd-Queue-Id: 497E3160011
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: nwu8swot6ehg3mzgngknpnpne943eomg
X-Rspamd-Server: rspam07
X-Rspam-User:
X-HE-Tag: 1796318476-641007
X-HE-Meta: U2FsdGVkX19m/nL4jRzU+4DqMDxwE56xqFzrff4LQgFqv2Xpr9g0dJpsp0OHA/JuDtKvKYp2/5LN4rRvfq9Pn3abP4OXM63urYkS0QybRYGZicO6u925mJcWOpq3J4VmZXA15MkZB8UfHm3ejxSdP2wBg1/xq734YUT4ovuRsvS8CQ8skbkF1cLUQMCJLviSGj//trErL3UVhWqsiVb8fq3WvH8CRWpMvOEEGnphEjNNGdaaqvqrM9vbFtC2y9ua4FmH5di89O+sj/HRw96eNHDQ5AvPmdYB/r0P0aCaTey76dfi9eWDEfR/Hgb8PYAgTOS1tetYAHJ9f7xwgSP88A06SFLtnj+bMNR8nLCYCVLXb1OBYDgvjmvQu3cw/usclUECSn3DKF+4VAeKKD33niv00pGIEuRdgiL7i5r9ZuEEul3v0NlvKsw0aT6HwLDkxi9UVsgFx3w8wXpr1f7rtagLg531YtJ/EogeEfWfPJucj/YnL9lgUtFrjV0Q+97/AyVvP5woSvZ8bMpuFYvj9iEuzvVfVyPrx8q1hbPczs74MTGBRO4Nls/tHIAH98wBc3hroF1fk8/zQK78CkmMvZK+uFePvWBz4M/UBVvePo3YvW59BuNYhl3J0dnezLhFPeCN5cTH6Y5xMUWWPoJ9Z82O6NCO4ynhCbbHTeA1QkSE4H+fqxjcqQmLUt5UA+SBbDOc85KeqVXIbnPsLsLEVee71Og2f3anonsShEucgNLGeUxANl+b80A+ozdsIH2f7XClGNE45c6LpS7+aXkg7X0UuhKh96S7T1Bi65VrpF9tKdBxDpCa2wUOd83Af9lhHx3h4imROOCo4gU4yC6BBYVB5PVVogrZ5bG6/fJaBijc+wgnPSfCVLCr/w78B7AFKZntD2zzHrVC0Z8LLsSnsywLFH7iQOiUQojmAefgOo7jSPdH5zorfiI9ZY3cDbZKLd5NiRSPocUlJdI6HWy
 kQn6PEgq
 byGnIMe1aM+rc/AE+Fkevruw11NsUP3jD5LlmpSSuqBBw0CVjM9NI4W2JHTVeEaO7C8IdeHU4nmT4lfPN9tFoT4enUj+XZcr62zFfa4kS7Fj8XyqKA9K8377VvWVqMsspRd6/GZMkUq7DPyRJm1tDZl4rF7YsjCrmszZWS1SSkfasCEMCVCsD2/ePrfbFxnuCdIlkdXEZ3xoRr4I+qYx+uIQFpwZAeRgE91thpYx0/gh6bV0hUbtHmsrtBLU8mhA2FjKwj5nUMJAeXnyYT/GCjqydMEDVYCawO5QpAeGPjgIYbzf27F6m31TpSP72EFqjFXYzjwa8QPKQ2feqKFsKTSR+2WHO86ALCnhw3vSzrcWFOwDrYejuj8yoahEYAFlXnoaS/H+MleCfKTkYeJJPP+fvQvv9yAJ9PiRDCaDmubOzRjTbcyTiA9o73ChvxvboSELuP9x+8jdqYZGTGKP2dTio9c9IDcHWfNFpOqEo3CqnJPUuh12UTUqe1IqvKdWTwjN/GG/c/wi3+518byci0kmiDgqKMhmaWzo7jsY64VVw29uwujfGMYokoC2X1cW6Fn9m/06L12riUpU3RgQxYVh4ojM1HAL5IJCb7PD9BM14q/A4oj85G14hOp+gyXEY8zYtj0NGl/PYePBZGWDl5Q2hc9xhHEJR4oUQ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 02/12/26 11:41, Valentin Schneider wrote:
> I had given up trying to set up some poisoning scheme to at least get some
> debug info under QEMU, maybe I can try again by shoving that to an AI.

Well colour me impressed, my good friend Claude wrote me a QEMU plugin and
a custom init to stress all of the entry paths & figure out what memory is
being accessed.

Supposedly, all vmalloc accesses there are:
- the task stack
- the idle stack
- the hardirq stack

with percpu_alloc=page this adds percpu accesses (e.g. PER_CPU_VAR(cpu_tss_rw + TSS_sp2))

I now need to sift through the claudeslop, but that sounds promising.

