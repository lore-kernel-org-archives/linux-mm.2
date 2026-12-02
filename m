Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A7715606A696
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 10:41:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=b+jYKHny
Received: by kanga.kvack.org (Postfix)
	id CE8506B068C; Wed,  2 Dec 2026 05:41:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C992F6B069C; Wed,  2 Dec 2026 05:41:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B87AE6B069D; Wed,  2 Dec 2026 05:41:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 86C0F6B068C
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 05:41:51 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 1BE88A026C
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:41:51 +0000 (UTC)
X-FDA: 85498702422.10.DE5ADC3
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	by imf09.hostedemail.com (Postfix) with ESMTP id 883D2140006
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:41:48 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=b+jYKHny;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf09.hostedemail.com: domain of vschneid@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=vschneid@redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796208109;
	b=DOJj95A2tsB5ym664h8RWYrGf8TFdfeatYPJHi2t2fRn1+Xw1YhRthV1QpDNh+Rl82IhCH
	ie698JHvTUQBkzX5p/uF02bHWpcczGCZ4CU1psrkinIrK5ZDDSUwfeQmbQ/G3XODNu+bTI
	tkkq0gTLg+z1E6F0JhoY/UrZYGoNa2I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796208109;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xqyD/Zk8dHjLR8zJjVYbaNrnvAUYOp6LdLaS14E8gb0=;
	b=reF5SprwEStW1I86sz/uJ3sJdcijv6IontlDvb16GuZ7DT4fbQmpto/Hz9pi3LFdYJBODa
	0mKbFHChnh9rqNhU9Qhdyp17XL1meUhsM2b5GBPBYCGMgpo03kU15VaBJRbIqKW7akN5Es
	ffe9U367QRpKTJvJwOXZu8I004D8GNc=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=b+jYKHny;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf09.hostedemail.com: domain of vschneid@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=vschneid@redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796208107;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=xqyD/Zk8dHjLR8zJjVYbaNrnvAUYOp6LdLaS14E8gb0=;
	b=b+jYKHnykU//jKsrmE97h1CF1ZEL8debTklwgbQpLK1ViTj54l772loLLTiiNbJop5qGn6
	fPER/6mn9KDgucRw96OlttCI0PbaPaO9t9wE2evrPw9EpCiqPB65Tlzh+8KKMHNJro82IJ
	H45kkVScS2OxojE1VbCLia0CqVyxw6U=
X-MC-Rep: binary re single
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-517-HZaeS2kTOkq9qJ_E55HPTQ-1; Wed, 2 Dec 2026 10:41:46 +0000
X-MC-Unique: HZaeS2kTOkq9qJ_E55HPTQ-1
X-Mimecast-MFC-AGG-ID: HZaeS2kTOkq9qJ_E55HPTQ_1796208105
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4a1fdde384cso95096195e9.3
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 02:41:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796208105; x=1796812905;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xqyD/Zk8dHjLR8zJjVYbaNrnvAUYOp6LdLaS14E8gb0=;
        b=tG2TdsB2ge4fz9Z/K6nR2ckhww8r/b2SDFKPOllkgBk6Kr9Q7sVlzRGhGwNA7b6KYm
         8JrTQwlALbn6vhy2NGDjNNcbhdoJAj5mccNgUq6a4AjnW9O/rGh90sOY2FTtDMqlBUly
         h/C4yRf7eQXkc2D4OH09ZJaMmXcWr3yQtuSnL5mwoFCd4NPMjhvHAtjKIrYtEV/Ih5wO
         KME9yHfRZQdxrJn5RJn76jY6A76UkG0CBlHZnxs8g+lMVFMCMlMzDIrhWLw7VHeJRMjJ
         sGDxDU1gy6AYdxgWrl1uv/xD8vkMZmZR9aCE5G7vzhEzfGf/r62vqxu7Xj5+uTKj/y3l
         G3Bw==
X-Forwarded-Encrypted: i=1; AL+hErHLr5aQJDR7OhnkEzlKuffuhhPZu0si/mMaoIp4oEkfukErxYZSDjS2DiNVP4VxbRPdZ032dL7lOw==@kvack.org
X-Gm-Message-State: APuU4Z9a55GpfqSxs4+KJlhXBNZ0lVAeSyVsiiCmNETc1YRlH81ysV+A
	OiGY8cs1U5qHot+bQTPi/wbMFdyiF5B7avUksWxSU/uUmab4gt+sXfqbMYxg/LM6lHdQy16cVyn
	qwDsdxdBVx33IF9FLMgKso6Ff7zLb8NOKlEzEZdq+qqBkY+JfjkIb
X-Gm-Gg: AZFdTZfwHlsWjxH7Q7KyenK+yN0NwORu2tBNtlrrDsA6htNgpNVOfo4WnDjsDFbRTg2
	+imDchCjwI0dukFnwjlxp4oQvElVZj7eqG+0Hbvr/0vmc85UTXMYfjokMVDMIs+UnLya8gWptvR
	nVs2huwdYMEHgkDuAQlUcjcvurXukC5q+Qj2ZDKQZX2cEb+6ZuNBSPEc0fcGeD4QRUgDPTCrdE+
	+rHdmKLXWC83B82xEwm3lGi5d/qRjWOxwyGKqfRO3rbgbQk7GyYY0GRHYhTIPHDa+q0BHGqQHBO
	yGg7iyyFtZKnybp+aRXQjkGubUv1GSBCez0PsQyV77BDGwPtuZEwrmJ5VDC+jp7FkPFkALjYQ/m
	zZatlv/nwZs1m5AbtquELW949dqzioEcCM69ZZnrVLcEX6AHH37QbtMIS6OZQwoRXNJrygAvr4H
	ymvfR7FQqELJoD6EYB83Bl5Dug/ZO45nOspA==
X-Received: by 2002:a05:600c:37c6:b0:4bb:7033:c938 with SMTP id 5b1f17b1804b1-4bb888147b7mr800007725e9.14.1796208105064;
        Wed, 02 Dec 2026 02:41:45 -0800 (PST)
X-Received: by 2002:a05:600c:37c6:b0:4bb:7033:c938 with SMTP id 5b1f17b1804b1-4bb888147b7mr800007395e9.14.1796208104708;
        Wed, 02 Dec 2026 02:41:44 -0800 (PST)
Received: from vschneid-thinkpadt14sgen2i.remote.csb (213-44-135-146.abo.bbox.fr. [213.44.135.146])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884c3063sm1030993215e9.15.2026.12.02.02.41.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:41:44 -0800 (PST)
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
 Morton <akpm@linux-foundation.org>, Masahiro Yamada
 <masahiroy@kernel.org>, Han Shen <shenhan@google.com>, Rik van Riel
 <riel@surriel.com>, Jann Horn <jannh@google.com>, Dan Carpenter
 <dan.carpenter@linaro.org>, Oleg Nesterov <oleg@redhat.com>, Juri Lelli
 <juri.lelli@redhat.com>, Clark Williams <williams@redhat.com>, Tomas
 Glozar <tglozar@redhat.com>, Yair Podemsky <ypodemsk@redhat.com>, Marcelo
 Tosatti <mtosatti@redhat.com>, Daniel Wagner <dwagner@suse.de>, Petr
 Tesarik <ptesarik@suse.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, Dan
 Beimborn <Dan.Beimborn@qube-rt.com>, Pak Hung Vincent Chiu
 <pak-hung.chiu@qube-rt.com>
Subject: Re: [PATCH v10 00/10] x86: Quiesce text_poke() IPIs
In-Reply-To: <ac3844d1-dd44-446d-ac02-1eb087bd26fc@app.fastmail.com>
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
Date: Wed, 02 Dec 2026 11:41:41 +0100
Message-ID: <xhsmh8q28nevu.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: xFzkeytG7LMBXXqNtUCd-6_EeQRDM12FF7EYlzoEo4c_1796208105
X-Mimecast-Originator: redhat.com
Content-Type: text/plain
X-Rspamd-Queue-Id: 883D2140006
X-Stat-Signature: c9xupsyxyzntqzh6w77rfajsysmt5q7c
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam04
X-HE-Tag: 1796208108-108253
X-HE-Meta: U2FsdGVkX18DCZSbkC/OGScu5/GB8LT/AWo0D6p2GobCjbU4OwCZ8OdjrIMGMA147VxyBxOKYNmM7oQmJ61oftiV08lOilhKs9EUbFHpUTiOoJF2kXlN4j5hqWHFoUuW2AdTMQ49vbbCQPTYbryVoPBb1jm5n5tm395wvtPLZ0WDG4gwlp5uKvX57YoCwK6Q6ZPCwtX31i9+100mB4S80ZJxjFxLN8WY5Ru1Z/2hmhQFSujonIiFDfl2Qn8lNjQvdqVY3rwHNXz7bc979MsyOBUuD1SgwgXkqB/Qpc03KJ5mKXojwR4oPYbHhf5uTzSxvRcmoxVKr2XrlkeI0C+aKQNP86AQ8zwqlvkRXJ48pJdgX2bodmC6TAEW48O1lvCNFvClY4Kcpo5QGK3lX1/beWLCRymewNlQRZFPvuaNxUIFB56TSJCVv0CVV/wrIrbtwy2P/dFQMScmo6zt5Ot8PTx/UrzMPNHffBrBuG4S5Z1lnDTZMbMPOzvj7CSFoPVKo5GDvxekAN/WybWOmgP/1r0Gl9gP3QLx8mxX4/YDBBIBGDFLMddl2+oioymmzi2hHeoh5r8d+/4Tvziwuq6qbVsguidFXsRlBm6xBx4M39uP0gVjhs6tksByeYX/7crFKV+7JYSWTELnHXqE36F6/Xc6l9f5mijystKF3ETSHTh6CVXR5aJNQCYNPLB1EyVbpZdd1hBDW/XhsmgIj+NA54tCAO311/oTTIoi8syfVswto2OeE0M0ra/tDu8uhQNXNvSDJehiUbpD8Q1E5a19G2RBg6Z3+mBlRXKAccOsFIfW8G6A9dGKcLvETbBS1353y1IAqRMtm9BM+QfJ1kn0d0S37B63IvhIxtWj1SSHPulIMhIBTuZc1ivwakjbaQBeTObcCuBmDmHfb+kPN3m1jcOwXSLOZgMoDI5Yz3pGgxSWioIiNuZ+Q+fQAYnkSN0GqtNLjOBu2BtrVmV14lN
 0Fahx3bn
 S42d77qAJ6t2gfK1Gq3RlAkA7IT2kPLQE81cNWWUbcAxgdxws1tx9g0Ior18NzBclqiya7FH38+xDBEhVNRx+X5txmWEmuz9NtDiDLZsLUsObbsl9rW4SzbfefZTn54X9ylpAl627wJCoi1PHReZKgtIrapQjQpZA+iq+Gl+SNJKGtfUtNg71bCIBiIEcDa051FBccVCzl+l6/A0QAiYlsGXf7ApRy/RAwx8a9PSzUqgauR8NbxwBlsJHmyIF6iRkHwGEq4Ov4tGlFOHmue5C96yrUs0XDCcajaiI8r2FbaC3q82DOIXssTCHvI7mSwi5vgZpRgnoDc7+YFlb0Y/8F0h6B8bOjB0iFsvsDGlgpXmMqfetevgljvnbLyQ6gVJo8Tm9STzZ+9+LfFR4RjVb9cZ7cz77FJCQtdC9rH1mR3lyWDTiafNk2N+lDsNANvQussKikTF4Iqf2G9tqTgBZp/4nmgf+GkIeFgPpTPR+lHyeu1sz885ip25b8Vit9gjRa8kXRmpS/bozUSp2Nu0k04cZI0zSf5YN5eaUYPUJ5+R6c6X+6DwfTmTavw837skjN2vdMxoaBnRU6KzopHpqNM9Yop9RB392gUJvLMkFWEU56MLgzVe0AGYKNhzPY1XGizsgfAp3V8xPgvWUYiFni2Oqdwz9pTH16FN/
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 01/12/26 13:41, Andy Lutomirski wrote:
> On Tue, Dec 1, 2026, at 1:28 PM, Andy Lutomirski wrote:
>> On Tue, Dec 1, 2026, at 4:55 AM, Peter Zijlstra wrote:
>>> On Tue, Dec 01, 2026 at 12:10:26PM +0100, Valentin Schneider wrote:
>>>
>>>> The real problem is those (kernel) TLB flushes. I found no way to
>>>> check/validate when/where exactly vmalloc accesses can happen in the kernel
>>>> entry, so the only sane approach was to have the catch-up sequence (TLB
>>>> flush) happen exactly when any vmalloc becomes possible: at the kPTI CR3
>>>> switch.
>>>
>>> Right, so the task stacks are vmalloc. So since you didn't qualify what
>>> vmalloc accesses are problematic, it is pretty much the very first thing
>>> you touch.
>>
>> I spent like thirty seconds contemplating exactly how nasty it would be
>> to try to implement all this cleanly without touching the vmapped stack.
>>
>> And then I decided this was a nonissue.  Consider how we actually reach
>> the enter-the-kernel code: we start in the kernel *on the task stack*,
>> then we run the exit-the-kernel code, then we maybe go to userspace and
>> come back, then we run the enter-the-kernel code.
>>
>> There had better not be anything in the kernel that changes the task
>> stack mapping and relies on an IPI that runs in the interim!  If there
>> was, it would surely crash us just as crashily if we were just
>> executing normal kernel code, expecially with IRQs off :)
>
> Let me say this more clearly: no one unmaps the task stack while the task is still running.
>

Right, the task has to reach do_exit() in kernelspace proper before that
happens; I think I had established quite early on that this one of the
few safe cases.

The annoying thing is that I can't quiesce kernel TLB range flushes /just/
for the task stacks, there's too much indirection and from what I've seen
these flushes are mainly driven by __purge_vmap_area_lazy() which is
completely out of line.

Ideally I would like to have some static/build time analysis (like objtool
for the text_poke() stuff) that can catch vmap'd accesses in .entry text to
  1) validate this stuff
  2) prevent future breakage
but again I fear there's too much indirection.

I had given up trying to set up some poisoning scheme to at least get some
debug info under QEMU, maybe I can try again by shoving that to an AI.

