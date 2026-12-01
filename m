Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F11F5606A320
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 21:42:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HjhUYWiJ
Received: by kanga.kvack.org (Postfix)
	id 1088E6B05B3; Tue,  1 Dec 2026 16:42:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 092816B06A1; Tue,  1 Dec 2026 16:42:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E9B256B06A2; Tue,  1 Dec 2026 16:42:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id BD5E76B06A0
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:42:17 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 3E0CB1210AA
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 21:42:17 +0000 (UTC)
X-FDA: 85496737914.13.03F18FD
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf25.hostedemail.com (Postfix) with ESMTP id 2D0BAA0011
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 21:42:15 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HjhUYWiJ;
	spf=pass (imf25.hostedemail.com: domain of luto@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=luto@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796161335;
	b=y/wXNc+SR4bkoP+eHXdHwOwVVng1/kREfgRgiTqvX5AwyohC47qWCntTf2aCzmj1bIy5zu
	wEn//fgMNKrTn4G6Sl8DUpMlsqgJJu1v0pyJGEXcfULGnVpYKVAo+gkfSOw1qjtezFhlV3
	qsoz/sGXJn3UHUCpdROfHpUkujM2lDc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796161335;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CVQgJE1MHEu3kVD/eexQMBpNXwsyf9wXSB/kr2Q6fsQ=;
	b=Jf9sy6vqVJaP3Nn9oQBNe9Q4mnTUegNcUgvv52ld8+Bjp2fc+4Fd6T+HC5FTFA5K40g6TW
	aEf8BzSF4ecQVHj5IcXKQV9NtFylDWs93M+aigZ5ckeTyl7tA+uuRNzfiO3deCVTjd04vn
	/hiPlgGm8jOqaFXRDTJhud2S3mdxOGI=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HjhUYWiJ;
	spf=pass (imf25.hostedemail.com: domain of luto@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=luto@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 51D6B613A3;
	Tue,  1 Dec 2026 21:42:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D7671F000C1;
	Tue,  1 Dec 2026 21:42:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796161334;
	bh=CVQgJE1MHEu3kVD/eexQMBpNXwsyf9wXSB/kr2Q6fsQ=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=HjhUYWiJOs3MW3wZw04Gsx6oHheCMQR0vVBfm9prgyvwl08yBaId5HeiT49d5KGwV
	 YLPWR0NgDIeBXiEXFdBHRTZQhrYzhMs1CLIMZ56OrzEFoF1xXQz/tKmO34DwUagJvc
	 D4Djvs5O+v9QWKZV+Vw+EKMnMFFvIR7qV16ujBQW2brJ5z2zcjE/BGCGCahxuZAjeo
	 8iwADZlZ9HBAgV3piabm5stVm9UW7cggJxmbybrSiWqb2SlUJQ/UZbDC1qlCbVhq7d
	 3CeZjDVqJc0yBxgmzr1i3vhkba4EZ5iuiVxXFN23JX5XBNBQEIa0Lov/GfzqEy7S6r
	 g4yhiIgJrSflg==
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfauth.phl.internal (Postfix) with ESMTP id 6D180F40068;
	Tue,  1 Dec 2026 16:42:11 -0500 (EST)
Received: from phl-imap-02 ([10.202.2.81])
  by phl-compute-01.internal (MEProxy); Tue, 01 Dec 2026 16:42:11 -0500
X-ME-Sender: <xms:Mz8Pa2NA7bacodCr-VxRCsiL5BeaVbWIMIs-FFxU8SkCOEbJO_FQig>
    <xme:Mz8Pa_wvsBtJdZWfBXUV1M6GqMUA8UsJ6JDLK7kfMWsxZ6LlWDcaiGHdwhJuXjU2M
    NmCi11iM6PLYJe-LPFkwP9Kc4__4it-AhlzN1Qgqjqaq1JF3Mwf-8M>
X-ME-Proxy-Cause: dmFkZTFWwH4mtrqUWgxTnn0b4zgH4O3W9dTkRY9nk4ABA4JLEFNt+FZAUYZpuInvwNdtWV
    HelPt4VL4UXQzIq6x6KL0XpkI+1PudvHbYiIE/NakGuVaqq7X6EM44E16z06KvTl16HJ/4
    Zzte+t2/wAaonGkMtsjPwWQaOr+CI4l5+CPaM56cOHfZhuWincUBBYJVDhPxIa7sYSOOzH
    5rxkEqWtBUaTG/WndWGSt+Vo9KAKE2NJEESoYqSGvHkzJhM0BxY4jP6DIb6AzAjemP3DTX
    83niAFeBUFoAGBz5Ql/kqmT8EUYG+bxNHB0IR7J7zpsUkfV2qGOJQM8H8wkmjtmnFUdqL3
    xqu0i6mhrL5oLSRcGUy0S06IjDfZlxs+n5s3TsAxHYkJi5+LOHn0EgEL8Zyr38Q84j3RB/
    KN5tKMG04DRt+BF2zdTTudP7vAyFAv2iAkjKXBBE4NoQHWtDQN3FYKTqFpzeht8pH/xxIH
    yYna01dou38oM9qJSPGDx2OO6/poLq5SD6mAF2m1kcxFt2559Rsw6PSShDkcMiyreeRWw8
    AaBFGcdNIvF263FRu6aJOdKU0+U5fVDCSQDeOrR74wF3PhxPQoFx+r5J2EtToKks37zkRo
    ydGk+blv8vDTY4Y7IUHILMexIsUvBhIvbuyFdC+uy4ZlzmQ5DuEZsGVIOYPg
X-ME-Proxy: <xmx:Mz8Pa4L-_E4MC97sInGVElsAKm_dZu0ioePydzw7IdMSrwUEyKPCCg>
    <xmx:Mz8PaxM_q29MiB01F34Ga_JYxi7At7DyZ1bWzfdviwjJKy47bCYoTA>
    <xmx:Mz8Pa7oDuvhWXlRb-kWriQZtA2pOkRKNvvriAc4neVPlRt0Eogrfag>
    <xmx:Mz8PayfCsiQUfOLm7DeFnV-tbiySsquybU7-NPxwuUF9F5r3i0yIKw>
    <xmx:Mz8Pa8Y5KdGRk2FoQFxcHrGsQWFzJZLWlKiRuQcZoDkQ_PgvXJoml4CS>
Feedback-ID: ieff94742:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 3C8B270006A; Tue,  1 Dec 2026 16:42:11 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: Ag4FU-lxcIVg
Date: Tue, 01 Dec 2026 13:41:51 -0800
From: "Andy Lutomirski" <luto@kernel.org>
To: "Peter Zijlstra (Intel)" <peterz@infradead.org>,
 "Valentin Schneider" <vschneid@redhat.com>
Cc: "Steven Rostedt" <rostedt@goodmis.org>,
 "Dave Hansen" <dave.hansen@intel.com>,
 "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>,
 "Linux Kernel Mailing List" <linux-kernel@vger.kernel.org>,
 linux-mm@kvack.org, "the arch/x86 maintainers" <x86@kernel.org>,
 "Thomas Gleixner" <tglx@linutronix.de>, "Ingo Molnar" <mingo@redhat.com>,
 "Borislav Petkov" <bp@alien8.de>,
 "Dave Hansen" <dave.hansen@linux.intel.com>,
 "H. Peter Anvin" <hpa@zytor.com>,
 "Arnaldo Carvalho de Melo" <acme@kernel.org>,
 "Josh Poimboeuf" <jpoimboe@kernel.org>,
 "Paolo Bonzini" <pbonzini@redhat.com>, "Arnd Bergmann" <arnd@arndb.de>,
 "Frederic Weisbecker" <frederic@kernel.org>,
 "Paul E. McKenney" <paulmck@kernel.org>, "Jason Baron" <jbaron@akamai.com>,
 "Ard Biesheuvel" <ardb@kernel.org>,
 "Sami Tolvanen" <samitolvanen@google.com>,
 "David S. Miller" <davem@davemloft.net>,
 "Neeraj Upadhyay" <neeraj.upadhyay@kernel.org>,
 "Joel Fernandes" <joelagnelf@nvidia.com>,
 "Josh Triplett" <josh@joshtriplett.org>, "Boqun Feng" <boqun.feng@gmail.com>,
 "Uladzislau Rezki" <urezki@gmail.com>, "Mel Gorman" <mgorman@suse.de>,
 "Andrew Morton" <akpm@linux-foundation.org>,
 "Masahiro Yamada" <masahiroy@kernel.org>, "Han Shen" <shenhan@google.com>,
 "Rik van Riel" <riel@surriel.com>, "Jann Horn" <jannh@google.com>,
 "Dan Carpenter" <dan.carpenter@linaro.org>,
 "Oleg Nesterov" <oleg@redhat.com>, "Juri Lelli" <juri.lelli@redhat.com>,
 "Clark Williams" <williams@redhat.com>, "Tomas Glozar" <tglozar@redhat.com>,
 "Yair Podemsky" <ypodemsk@redhat.com>,
 "Marcelo Tosatti" <mtosatti@redhat.com>, "Daniel Wagner" <dwagner@suse.de>,
 "Petr Tesarik" <ptesarik@suse.com>,
 "Shrikanth Hegde" <sshegde@linux.ibm.com>,
 "Dan Beimborn" <Dan.Beimborn@qube-rt.com>,
 "Pak Hung Vincent Chiu" <pak-hung.chiu@qube-rt.com>
Message-Id: <ac3844d1-dd44-446d-ac02-1eb087bd26fc@app.fastmail.com>
In-Reply-To: <7b67ffed-23da-474b-ab62-f9b87fb61a15@app.fastmail.com>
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
Subject: Re: [PATCH v10 00/10] x86: Quiesce text_poke() IPIs
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 2D0BAA0011
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: dtm898yamwc9u5g6i87o37tia39opqbx
X-HE-Tag: 1796161335-355256
X-HE-Meta: U2FsdGVkX1/dX0aEEiHnDue7yhtXJSd4YXE2MeoDxJ3jouZAHj+JOI5Nm9eF3nxe7wwEoISl6hohTEc6eY730HSbsHk0X7LyvESOB1XWYjcTyJgHsxZBQIs/XowsaIQTOTzsz1Liin2rYu7ctv+C7j9zbdYL8l25el8GZaxPADA3Uo2tHmk3RtszJWQB+7iCempTDDIEDEEdvdlhpgu+xIaLMiO8T78CPUpRBiARF6nSFbalKXmPDgQ2J1lb28mBFB7cS3lIegNx6CyYWXT8DLuKokngjimbo9HLXFZV36Gxki87IBvyX4rzpoOng7ZJqW7OACzewVelOMdO6Gc8ox4vWzrcO1ow0L5UBx/I9er6Runo0CcRbyBzhW8mKWVsAve+kJv+FmBFlhkLz10/fMrQH4Hh2nucAkr9kN+be68Ubzyz6lY4WoNehN1GD/YrG8RepuMaRd3HtfmDPBoN2E9cK+jrqjVXIW9fVKIMCx63hZubpn60cGpQTx/7IhHWd1GXUlDPYvye/HxF4ArQMWbyMLwWvuO7k3VIukpM3viewybMabgMTLbjM/X79DMmZGMgcJE/d/KvFNcw1B6RwX6y5/vTH+dsY5HUFCjIeIMtle9avtC2r2ekCatLXKUy7C75ZY2NrIMYkG1UFkniIqOBJSfCgusKqgSC0//jP/Poz4sQkdlYSTTOzXSfwgvTzTTqCkbP/JMZ10zfgYp7jg7scb1znksS8XGdNx/G2CASF5nnfJuh+Ylmu1y55GPChBQvyU6ko6q6/IWa2tYq61Ze5dke+dpeGq34uaRctOcWxRUqvFD0HWf1g4e6FNGwEqOR6fXCISPkLEWUMtUOEoX1eAwUMdDV2wkoGTQCOHAupnJ+9GXTLne9a7d8V/MnreO1ZEw0BFbqs7bQ3vhhf7T+3K+1HRt2OOJabDTQgUD9y9oAwcqsqACEM4x2KbmKVkTvnrfWCHjl8dOCoqv
 N65SbtdO
 melWYXByyV7j1nmUSUFkprEzKJztJHG6rkzQ4GI0BXqrI0YgG0Hb3n9qySHDQPkKpW7nsf5+MBBZKQpmGnc5OWTmtqdi7iaj85Av0ZoUoEdBIayKWwn4climzYJ17CfkIEHjQla+vKkW+93jA5DnWFzgwiuuNatilxZdss/FbDmPmCJ042aYoyd4umZkHmR2sLm1s1lVj+ZPmu8iyuGoJlIzf+w9HdXePHzotoBQ8f68bMfYwVu8JKxMfB1uVaZRar6WgdGTjhSG37eaLqLeROnRgdzvYByL7xvWorjb767LuljA6HFqW0mUFtWB6QeqbLy/Ch1rGwFsv/5qQGtC3zEPjLt6xc5plk//oKcQvN/3qNMK0io6o8RjKEI/35AN3MAbDQ5Wh6M2WVdSj/D3SMe8C0ID96xwjPaaO5eIp6tkxcrxnduI7OhuYfe1JIga4K+mMX+62xhyUT1ePJkSt5FRGBFDzM8g06PMBYsISnYRKV40+gqur6fE18SI4Va3f3YA2xfFzxKkCXL7GTTKIacPTlt//lUw9qmM+
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On Tue, Dec 1, 2026, at 1:28 PM, Andy Lutomirski wrote:
> On Tue, Dec 1, 2026, at 4:55 AM, Peter Zijlstra wrote:
>> On Tue, Dec 01, 2026 at 12:10:26PM +0100, Valentin Schneider wrote:
>>
>>> The real problem is those (kernel) TLB flushes. I found no way to
>>> check/validate when/where exactly vmalloc accesses can happen in the kernel
>>> entry, so the only sane approach was to have the catch-up sequence (TLB
>>> flush) happen exactly when any vmalloc becomes possible: at the kPTI CR3
>>> switch.
>>
>> Right, so the task stacks are vmalloc. So since you didn't qualify what
>> vmalloc accesses are problematic, it is pretty much the very first thing
>> you touch.
>
> I spent like thirty seconds contemplating exactly how nasty it would be 
> to try to implement all this cleanly without touching the vmapped stack.
>
> And then I decided this was a nonissue.  Consider how we actually reach 
> the enter-the-kernel code: we start in the kernel *on the task stack*, 
> then we run the exit-the-kernel code, then we maybe go to userspace and 
> come back, then we run the enter-the-kernel code.
>
> There had better not be anything in the kernel that changes the task 
> stack mapping and relies on an IPI that runs in the interim!  If there 
> was, it would surely crash us just as crashily if we were just 
> executing normal kernel code, expecially with IRQs off :)

Let me say this more clearly: no one unmaps the task stack while the task is still running.

>
> IOW, the task stack is just about the only vmapped thing that we *can* 
> rely on to be coherent wrt the TLB.

