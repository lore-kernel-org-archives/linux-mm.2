Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F3F98606A32D
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 20:19:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eCWYy4PT
Received: by kanga.kvack.org (Postfix)
	id 01A396B00EF; Fri,  4 Dec 2026 15:19:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F0E166B05B1; Fri,  4 Dec 2026 15:19:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DD7EF6B05B2; Fri,  4 Dec 2026 15:19:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id AECBA6B00EF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 15:19:39 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 4D2CDA047E
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 20:19:39 +0000 (UTC)
X-FDA: 85507416078.21.F8A10F2
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	by imf11.hostedemail.com (Postfix) with ESMTP id DFC324000B
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 20:19:36 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=eCWYy4PT;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf11.hostedemail.com: domain of vschneid@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=vschneid@redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796415577;
	b=QrifcS1upBryG9K9T3WlbPAqudklY1oxWj39hnaPrufRn5pg+QhMnmORlfRVO6vl77fmsN
	N3zANH3DGrNTlDEF1tdx3TKaRS6Xnc4myA4sFixB1DRyGnCZ8byn5eqYsh5wKFcL2UJtRG
	MzEtDvKT15gFiYV+7lyIAfXtlen1Xa4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796415577;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PoWW3AJqaZeMwRP3Zgu6RZUhxtc2964Qp3VzM/JioxM=;
	b=eWYKf+eUVHvSbc6r3pIXoeTz6Sec3V5fkaGRu3nLXOFXBYiJUPPDiHBB7MlPGMRGx//paW
	KPYBocC0KbRQkcf3VdN/Dbgzos9fcHbsc5u1T9BC3RQL3MQ8paqQ4bN/u/WtX/BJCkYofU
	sjKA3bm9NBmQoORwBca2lP79YdPh3jk=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=eCWYy4PT;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf11.hostedemail.com: domain of vschneid@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=vschneid@redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796415576;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=PoWW3AJqaZeMwRP3Zgu6RZUhxtc2964Qp3VzM/JioxM=;
	b=eCWYy4PTeOMwWKXsAq2N4eJJhVClb6/Sx0QBzfsFgiU0UDtIYl9uiNPdxlBp4kSdeZ0xUQ
	gdv2GVNLYXMhdQ8exzgXmZembBvGT/SW6DAxBE1nk8ZWLmNkWeuHmtabcwtIuxzGyeRHfT
	QnUvsIWVjIe76X2IjaCu4wkLvaRXeho=
X-MC-Rep: binary re single
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-20-vGsY794VM_KO50dBwRO4Dw-1; Fri, 4 Dec 2026 20:19:34 +0000
X-MC-Unique: vGsY794VM_KO50dBwRO4Dw-1
X-Mimecast-MFC-AGG-ID: vGsY794VM_KO50dBwRO4Dw_1796415573
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bbe8f1fe67so9289085e9.0
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 12:19:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796415573; x=1797020373;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PoWW3AJqaZeMwRP3Zgu6RZUhxtc2964Qp3VzM/JioxM=;
        b=RR7n0nfKoHKT7VFllkmZmmN4a025k8AO95qCxQSbsGoN5cfQbVxO+tidgJwuUPCY0I
         MCvI6g9hkVhRIXjiNg2Y0CNITNW51B1lPN9Nm4wbu44NH9ZkvQ0c74t3YthY9UnPg+CL
         7he1Y70tWmAC6KiNYwiQgaVQvn/oBnkKqRNIKKiO9uNuk6JENA+wjgjp0jXLXOdllUAG
         TggBeFw9SL8eT/opsdoVcAe5z0cE4LUQvnxUkh3YkePxqGzQfdQHiZbQuIYpk+s28v+F
         hR6g0xmzW0u0WO+tpKUft1FXXMIltt+nSQ4V3mNNzed6CFceVoTVj1EbRJz1OEnCPTd/
         dunA==
X-Forwarded-Encrypted: i=1; AL+hErELvL7TkLK9JU/7do5hIe12n0h2/bl55nQMMp2R3Q8lC3qqp+s9rL3ksxKq8zRL0F2M8GNZtJ0Mbw==@kvack.org
X-Gm-Message-State: APuU4Z+WHmztgNzEjb4kijFZFivJd+PI3ykfJxFtEzmvI6+bRgPwpwd3
	UNjUmZ2eNdwV2oZBAuoWpNPzyNxPFWRATGYgxSWo+l2Xv0UGIii33+C0Zw1W9Qke2fo04u+b31v
	jqoXFMTSQTacAAL+BrlRQbvMZJfzcF4ucPCMVvOM2EGtdTlM55a/s
X-Gm-Gg: AZFdTZercHKi/qT+/G0ZQCmR3Zi9oIFJYbOe8eEIXfnLx6ZTDlOSir0IXfCuhMiOhW/
	+QeZ49sjFnjDRCyKx52v1toZRICf9KcvHrv27xMDOqJToL8JOE/wN/PDe4TrGcpZF0aJDc2of2L
	KyXYWuOfzYFJlmsPXWR0pPJZc8GolMTeEaH3s3VgKW6do5roWKu1Y6h2HBUREHYXAJEJx+Y18p8
	ai2Tajv/HOkn4BmMGcXiS5BHNlN9si0G7te+Y9SwoDWV8G3G/9vGeJXYDUfsTbhwJQv0Q9t8ZYx
	WCi8Jr/N/Kthf004cxhOrzxRANB0e1DLnzUiJ/WTgKMTe27x7bpWUZ+7acI7XQ+GF+nfmBiQf9g
	EYAOp+bTuOs3OCxOp/sT87eWTjWHiYFMbj1w7dp44Fgb3OOKWiNXjoppXog2hra7mMFcENTNiC5
	m5ur/+hWgrDvfvXjP78GfYYKOwV8UFG6Auow==
X-Received: by 2002:a05:600c:8b64:b0:4a3:5991:718 with SMTP id 5b1f17b1804b1-4bbeb89563bmr60665225e9.16.1796415573206;
        Fri, 04 Dec 2026 12:19:33 -0800 (PST)
X-Received: by 2002:a05:600c:8b64:b0:4a3:5991:718 with SMTP id 5b1f17b1804b1-4bbeb89563bmr60664695e9.16.1796415572869;
        Fri, 04 Dec 2026 12:19:32 -0800 (PST)
Received: from vschneid-thinkpadt14sgen2i.remote.csb (213-44-135-146.abo.bbox.fr. [213.44.135.146])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e1a59a3sm7059447f8f.7.2026.12.04.12.19.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 12:19:32 -0800 (PST)
From: Valentin Schneider <vschneid@redhat.com>
To: Andy Lutomirski <luto@kernel.org>, Linux Kernel Mailing List
 <linux-kernel@vger.kernel.org>, linux-mm@kvack.org, the arch/x86
 maintainers <x86@kernel.org>
Cc: Thomas Gleixner <tglx@linutronix.de>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 "H. Peter Anvin" <hpa@zytor.com>, "Peter Zijlstra (Intel)"
 <peterz@infradead.org>, Arnaldo Carvalho de Melo <acme@kernel.org>, Josh
 Poimboeuf <jpoimboe@kernel.org>, Paolo Bonzini <pbonzini@redhat.com>, Arnd
 Bergmann <arnd@arndb.de>, Frederic Weisbecker <frederic@kernel.org>, "Paul
 E. McKenney" <paulmck@kernel.org>, Jason Baron <jbaron@akamai.com>, Steven
 Rostedt <rostedt@goodmis.org>, Ard Biesheuvel <ardb@kernel.org>, Sami
 Tolvanen <samitolvanen@google.com>, "David S. Miller"
 <davem@davemloft.net>, Neeraj Upadhyay <neeraj.upadhyay@kernel.org>, Joel
 Fernandes <joelagnelf@nvidia.com>, Josh Triplett <josh@joshtriplett.org>,
 Boqun Feng <boqun.feng@gmail.com>, Uladzislau Rezki <urezki@gmail.com>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Mel Gorman
 <mgorman@suse.de>, Andrew Morton <akpm@linux-foundation.org>, Masahiro
 Yamada <masahiroy@kernel.org>, Han Shen <shenhan@google.com>, Rik van Riel
 <riel@surriel.com>, Jann Horn <jannh@google.com>, Dan Carpenter
 <dan.carpenter@linaro.org>, Oleg Nesterov <oleg@redhat.com>, Juri Lelli
 <juri.lelli@redhat.com>, Clark Williams <williams@redhat.com>, Tomas
 Glozar <tglozar@redhat.com>, Yair Podemsky <ypodemsk@redhat.com>, Marcelo
 Tosatti <mtosatti@redhat.com>, Daniel Wagner <dwagner@suse.de>, Petr
 Tesarik <ptesarik@suse.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, Dan
 Beimborn <Dan.Beimborn@qube-rt.com>, Pak Hung Vincent Chiu
 <pak-hung.chiu@qube-rt.com>, Linus Torvalds <torvalds@linuxfoundation.org>
Subject: Re: Exact context tracking (Re: [PATCH v10 00/10] x86: Quiesce
 text_poke() IPIs)
In-Reply-To: <306681de-7c6b-4a04-bbf8-5a1e2d30cf6f@app.fastmail.com>
References: <20261127201221.434876-1-vschneid@redhat.com>
 <0ec10a62-c496-431c-a6e4-158b2c9a9a6b@app.fastmail.com>
 <xhsmhecc1ntib.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
 <35f7bf0d-651a-4d90-b0af-b4daa53f1f8a@app.fastmail.com>
 <xhsmh5wxcnetm.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
 <f41e27af-8db1-4ac9-a4e9-d25c5daa3b33@app.fastmail.com>
 <306681de-7c6b-4a04-bbf8-5a1e2d30cf6f@app.fastmail.com>
Date: Fri, 04 Dec 2026 21:19:30 +0100
Message-ID: <xhsmhecbwssrx.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: HAw8RZiPCC1SkvOnkc0G76TRG9WcuzGTo7GQmH5IKNU_1796415573
X-Mimecast-Originator: redhat.com
Content-Type: text/plain
X-Stat-Signature: rjznkfb4fj9qmmnox9zp7g7176e14xoo
X-Spam-Status: No, score=-6.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: DFC324000B
X-HE-Tag: 1796415576-148084
X-HE-Meta: U2FsdGVkX19fqKZBDNHB/LZzYNF9wYv1Nto/0NDrMWTJyOMFL0bHtNURdYvCPodmDKo7BE9QjiD7y1rcKrCynBp8MoIwHJexM/5xsfBZo6xBxMJ0tNOZTKS5l/Kwa8YtypZFHEoed8cpSUwM2my+QMEAyfcXZNO1zXmPyPmf9FB4MpfmEFZ1noFeDTZc9fhZzEQ+CvrQdo5yU6smhsSCU7MCCkporcSdoBzuDU+qs58PaMZdRN1X5Dj8YCbkwxGlWwKejPDdKSVycafrQrTxGY5BLYDMzIXqJWMXZTVfXW5UAX2HpR+IEthatHk1QY2ICMllMEvP1zZkXbBHnjvc5YKvVPqFpBcFiCaovD9flY4Ll3hnYzLdamNHSdwxlKKjA2S7vIbfH6f/zFJj+/PfXi/qOoiApRiNBmY+OeRJ7O1Obf8bQDoGP674Pwfb81rqL9p/7IY5WYUTg9OGMQYOpqghd9InrB0HXv+r7SPGvENf7TVkSBLW9/Gw9t8I994BKRilVB/ua9sPBHo1PilHUGfk3BCZ4X3iEI6vL06v7Sdv9++X1qeBvrX9qv+SeUFK/XBzJsOSViddtdmQHUNZghJx42mpfex5kTSVEezwKHqMVoIkRTB6CG95UQF1pLTMUlzR3KFsQrjXfU3Jd++kEn2ZCEbObq4N0VxkE6KzG1HkhTWqN2A+ujMsDWi7/Qe7dneHRtUaImx85UTeOvFQlhwxFCQHEBJgOV3cuxllGD+KV+TcRSJ5KTZ60Lbv4oWEXPt5aS2uQnLcUWCe+kR5zcTgNs14lU90wr+HayEsmTxRYQ7laufhQeAVifexM+Vv1xPmkH6qXIJTTYCYVg+vsZC17blMnpmZ6X/Ge03HXJN3hR9vm+BEnR4RFEvKCqmN5pWboK9DPAELuxeqcwmjvFxLnaj2qyWOjobhz61pERiCcb6SyD7eHR2oXTL78O+1CBULQZtbiUvlESsF69J
 S7f//GkP
 UBteE0+1lpowjkbI9yT9QSxOZp2ovvuKrdx+X620FjoMtR7+m4HFxDyuYj4D3iObNQGtZ04/2LC+M7fmwfXKw7/dSDnnU/swEVOWjf/dQBb9vmEjq8dOg4z1kHICbOTPciF7AFjCrxjOrgD94ywlDf4tAm9qejZmRbMjkF4V+poJYP4MZO2CJb5S9qBDlVESQHMFYlqM0QB7BHXA+eBusgyCKqFQ2e/ngcOwKn+9T6GXulcUw6C0IFkdzq+5jfxaV3Y3TMM+GbLenhjxKoB2eOJ8c7Lu/GBWB/V132M12AM5FrOGi3O7jOmyARnHk/esmsHN4m7HTxgKJrhQSJB4I0bSus4ayWkQOnAxSy2pCOcQQ6NPxpJmFuNtH+DzCyLttfE5OiEDngSLBXK3ZTnpRs1J92aiP5AK+4W7EcwxSuOSehJIWHGk9UYFvkwRdqupz2ezLXfELB9g9SijgufodyLnmU13/yv+Os7h3Je8Bs3ZPYebCxgOHIcTwP4mNn/MPUnPkKsHaoDO4tbfLQ6HYOHnWRyCHjfo9Gw3Zz1AbRaNGJDkErq+pVwX0wIkcsobKJ6NUeSjf4ULPAm57glOSDmNmi4gFnC2ypSqNGse6NytaJuYvklIWXP+dw7gpGBytQjbtl4zY2ZvqskgjYgnR8OwBzlfxUzJmvSvL
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 03/12/26 21:11, Andy Lutomirski wrote:
> Anyone want to try this?  Valentin?  This is a big project.  Also, Valentin, there is a lot in here that needs to be dealt with one way or another in any scheme that defers kernel TLB flushes or text_poke serialization.
>

Heh, I need to digest all of that; some of it sounds like what I already
had in the context_tracking version of this.

Wrt tracking deferred work, playing with the CR3 RMW sequence has made me
really appreciate having a single, unified & idempotent sequence. You don't
have to track anything, you don't have to care about nested NMIs, you just
execute the same thing every time you enter the kernel.

Yes it's expensive, but if it's limited to NOHZ_FULL CPUs then who cares.

So yeah I'm going back to fiddling with context_tracking, but it'll be a
bit different than last time.

> --Andy

