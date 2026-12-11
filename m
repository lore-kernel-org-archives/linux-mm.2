Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 03C0E606A32F
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 16:45:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=61vs/D+k
Received: by kanga.kvack.org (Postfix)
	id 164936B062C; Fri, 11 Dec 2026 11:45:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0EF666B062D; Fri, 11 Dec 2026 11:45:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EF7C56B062E; Fri, 11 Dec 2026 11:45:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B56146B062C
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:45:55 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id A3B301A0A58
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:45:54 +0000 (UTC)
X-FDA: 85532279028.09.6C03758
Received: from relay.hostedemail.com (unirelay05 [10.200.18.68])
	by imf22.hostedemail.com (Postfix) with ESMTP id C481DC0011
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:45:52 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797007552;
	b=DTwgy3MqoxY1wyBA5nZDUB8IyN/HcoOKEijigmbAn00uu/FJFolyyom5RBqmeMyRHQZ56m
	2iwS+UbyzJJoIPrbBT9R1CqP0KlftJagYCI/wDXWgK7arBU1YGdp19isYc/UNWD99L6guR
	wjHZMxRqNrwNeSwP+7h9SgcFXl+8vOA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797007552;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Ih/989HXs6y/Q1GU+T4MGfuutmaQRxU2sFFOE4fX8VY=;
	b=m8x/RyJq+1EPAPikScppgewuyEHSWuQ6/rCrQAtXioazh+ljFy2TXdeiTo+zZFrXt64wTW
	R01NoHyY6qKmRCvwjn+vx5+sOKO4wZ3Vl9A/sCYlZEPl6qFTnQreNLZo/guNUnLvOrkA+1
	sek4kG9Ealt8ET7tAp70s6Rx6/1MYPs=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	none
Received: from omf02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 0191640AE9;
	Fri, 11 Dec 2026 16:45:46 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf02.hostedemail.com (Postfix) with ESMTPA id CABFE8000F;
	Fri, 11 Dec 2026 16:45:26 +0000 (UTC)
Date: Fri, 11 Dec 2026 11:45:24 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Borislav Petkov <bp@alien8.de>, Chris Down <chris@chrisdown.name>,
 Andrew Morton <akpm@linux-foundation.org>, "Liam R. Howlett"
 <liam@infradead.org>, Jeff Xu <jeffxu@google.com>, David Hildenbrand
 <david@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, Jann Horn
 <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>, Mike Rapoport
 <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko
 <mhocko@suse.com>, Kees Cook <kees@kernel.org>, Andrey Vagin
 <avagin@gmail.com>, Alexander Mikhalitsyn <alexander@mihalicyn.com>, Shuah
 Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>, Masami Hiramatsu
 <mhiramat@kernel.org>, Peter Zijlstra <peterz@infradead.org>, Jiri Olsa
 <jolsa@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar
 <mingo@redhat.com>, Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter
 Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>, Catalin Marinas
 <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, Mark Rutland
 <mark.rutland@arm.com>, Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui
 <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt
 <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti
 <alex@ghiti.fr>, Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik
 <gor@linux.ibm.com>, Alexander Gordeev <agordeev@linux.ibm.com>, Christian
 Borntraeger <borntraeger@linux.ibm.com>, Sven Schnelle
 <svens@linux.ibm.com>, Vincenzo Frascino <vincenzo.frascino@arm.com>, Paul
 Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, "Serge E.
 Hallyn" <serge@hallyn.com>, Jonathan Corbet <corbet@lwn.net>, Randy Dunlap
 <rdunlap@infradead.org>, linux-mm@kvack.org,
 linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-security-module@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, x86@kernel.org,
 linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev,
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
 linux-kernel@vger.kernel.org, kernel-team@meta.com, sashiko-bot@kernel.org,
 Jiri Olsa <olsajiri@gmail.com>
Subject: Re: [PATCH v4 0/4] mseal sysmap: Choose system mapping sealing at
 boot
Message-ID: <20261211114524.5ce24fe2@gandalf.local.home>
In-Reply-To: <axq_lF4hftlq50IK@gremlin>
References: <cover.1796862702.git.chris@chrisdown.name>
	<20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
	<20261209203133.6942f991@robin>
	<20261210015921.GGaxoHed-JVVbEFUVN@fat_crate.local>
	<20261210092313.78d1a4a0@gandalf.local.home>
	<axq_lF4hftlq50IK@gremlin>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX18BG5ZyKF2EbnCfwtbglRs068RRTx3q1Oo=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=Ih/989HXs6y/Q1GU+T4MGfuutmaQRxU2sFFOE4fX8VY=; b=61vs/D+kb3TPJCaHKMGygMWGwPqgo4tMfiIXUtSXJ9oWckkBDbcBgJZWdNlnNeemabWZ4NetII//xV/wpkZc9ci6oViZXgF6f5MwA78+Hknspr3z3gxjV8H34C8Ujtq5h0JIhnDnNI/3dv8lu2ue7zg9ps0i9eGTYKI3X+Gbhyw=
X-HE-Meta: U2FsdGVkX1966hcgjh7hudlIhxoXk+Nkn4s+pXn/QbIoqSxFcTG0ZBCGddR8vedyeQyGaV3TjMZdQfwwlNAH8JngLaO19wU1jyI4RjxkjI/a2krPfl4l+jKzZA0wGThssvl4B2ApsUh6tXn1jrF/kssoIaYLzKGYE26tE6Ro2WDoYvh5Dfl2OR+4AuTNjPd5Y29bHD3HhnEfqsqdxPs0B8uKh3ewLKt32u5qLoUmfzOoitnZ3lF8GggabmtEOLEWJ/PbKRSDFN++T8+A1ym+CdeRtb5KMBfCRTvgwSkoZc+YcnhjCZO1rPgvJm3lXAgXsqSCCjq7l0aLAfGob15UdADq/Q5Vd4r3
X-Rspamd-Server: rspam02
X-HE-Tag-Orig: 1797007526-374734
X-Rspamd-Queue-Id: C481DC0011
X-Rspam-User:
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_2 autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: 4135hiidb1f61unfdui5uyy8jj6kr6w1
X-HE-Tag: 1797007552-347965
X-HE-Meta: U2FsdGVkX1+spTOZCfmZ0R53U4+iJD36boT7TeIgcCs6cGzXX9raumDMI1nwbDj50Nt2KalV4MjZTs5W7d7MJQ4MjgT5rkz4gaS/vkdaFgex5l4GRta5s+290G3M6GWk3O25Ul3XCqpDRmNRtcA7pDLCP1psOTzdKzr1HslLX7Yg74saF7FCm6c76xdo3yjG05yA2VE3nahzYUXgxA93e/n/DW2SiIFTJvijBDsMWQajUc6jwRbAtIX3Q7RDIhZM+nH4ST+zO/c6za66yyQZzyt6kLa2su8tKJHaZ17v0rrbx3MfbatO7/9/WUMHeiCCcE5jgHIJ7P2Liiot8rZvR/SUh+Kc4LBANbUMMk9vRZ3qRKWz/o4hC8EoaDM4oIQkuKUdlE5gsr8KyewOe4iY+V98665r04SoS5pxWjCQMc/b+Euz2hkpq5tkQRiEjGTttoijI2GYP6AGM2KC4mnvzmPITmB+jsCEYGrdiUeUsKvDjs62bQmQCF0r5S3GM0gUUVTlu9IkaSm9u833hwuNjenIKZUs2PlSVJkZ3RLjeGt+Zh9RCh3ZaITxQBlREwYmpOPrtVyh2NXtmNptRynnrUPW7ntViWhg+93yCmNt+JRaXTYwMvtmAObNsFAsKPoK+tnSGDulnw4+KhbgAvx6fN2z04mbvQvMlsi3zTSsCfvITJARaptn7isoPRbWFcOpHnC0JETrqoNxtuKA7cvGp0jjNHPMWHaLc/iXTZ4maHZlGJj9MJ4T1E8ELgSGzcwqZaDagxFYQ5/e/TeNkg5Cv/h2G6CyZQrSy8zP/QD4lb5RR8YXeGrzgiieMMWywmeia6bPgjf0PaMzPagKV4cX8c9nnrAxF44FEtM119T5y5r4Sv242l7eGElRERXtT4s7KY12Rz2wBVHyaj/ZLioBon5sfLQAP6JTqi/DqQhR7vaDDWn/osV4Dr5turCfDxMSyPxLSMCX7ens5jLeCuQ
 HAS/35Yf
 qzOP4vx2qYLyZYEkKJ7eej+7PlEgt+SN14LNayANh0OhX8zkCfJl32scDPbvOWr86DvS15UtGWLI2l3HXVB6bp+KMuAAG2Ek2AWdt97g//AjriOs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026 15:30:00 +0000
"Lorenzo Stoakes (ARM)" <ljs@kernel.org> wrote:

> TL;DR - (IMO...) Boris is right. Steven is confused.

Funny, because I thought Boris and I are in agreement ;-)

> 
> On Thu, Dec 10, 2026 at 09:23:13AM -0500, Steven Rostedt wrote:
> > On Wed, 9 Dec 2026 17:59:21 -0800
> > Borislav Petkov <bp@alien8.de> wrote:
> >  
> > > People have gone nuts with that LLM gunk and trust it almost blindly. Yeah,
> > > yeah, it does find a lot of sh*t but sometimes it is just way off.  
> >
> > Yep. But it does help in the review workload for me. When I see sashiko
> > responses to new patches, I'll read them before reading the patch to make
> > sure that sashiko's reviews are not bogus, and let the author know if they
> > are. But if sashiko's reviews are fine, I just wait for another version
> > before even looking at the patches. I'll read the change log to see if the
> > work is useful or not, so the author doesn't do too much work fixing
> > sashiko issues when I'll nak it anyway ;-)  
> 
> Since we're chatting on a series I'm maintainer for, let me be clear - no
> to this concept :)
> 
> Based on my experience (and I'm getting exasperated trying to talk on AI threads
> based on actual experience to what feels like a brick wall) this isn't the case.

I'm sure you and I probably have different experiences here. The above is
*my* workflow. I wasn't telling others what to do.

> 
> People send total crap we don't want. They get a sashiko report. They respin
> it. They respin it again. Sashiko gets stuff wrong. They respin it wrong. It
> gets stuff right, they respin it using a crap solution.
> 
> And that can go on FOREVER by the way. And don't get me started on the 'not this
> patch but' stuff.
> 
> Now you have 10x the amount of mail to get through/mark read/figure out,
> the code has expanded significantly and the whole thing is total nonsense
> anyway.
> 
> Sashiko is a very useful tool as a BUG CATCHER. It doesn't do REVIEW.

Well, for me, the AI patches I get are mostly bug fixes, so Sashiko has
been a very good reviewer on those. Because what happens is that the bug
fix being sent to me can cause another bug, and Sashiko usually catches
that.

I haven't received many (any?) patches for new features. Where I can see
this being a completely different story. If you are receiving AI patches
for new features, I'm sure you are getting crap you don't want. It's likely
a "this feature handles my specific situation" where a real change would be
something that should be much more broad. But people using AI likely don't
know to do that.

Thus, for the onslaught of AI patches I'm getting, I like the full AI
review as I've had many more real bugs reported than "no that's not really
a bug".

> 
> >  
> > >
> > > No matter what, the only thing that holds true is that a human needs to look
> > > over. So yeah, it sure does help with review but at the end, one needs to
> > > review the review. I am sorry but this is the experience I'm making in recent
> > > months.  
> >
> > Agreed, but I've been of the mind set that the human looks at the code
> > *after* AI has finished the review. A human should look at the AI comments
> > to make sure they are not bogus, but when the AI has comments, that patch
> > falls to the bottom of my priority list until those comments are addressed.  
> 
> I mean I'm glad that works for you, as above absolutely the complete opposite in
> my experience.
> 
> You end up with MORE to review, MORE volume, and I find the people are more
> difficult to deal with because they just respan 7 times (or more likely
> their LLM did) for sashiko.

I also use patchwork, and only look at patches that are in patchwork. I
ignore most the stuff in my INBOX. This makes it really nice for those that
send you 10 different versions in one day, because patchwork only shows you
the last version. All the other ones are marked "Superseded". You can look
at them if you want, but by default, they are hidden.

> 
> My inbox is already a disaster and I dropped all my reviewerships over this
> AI flood (I simply don't have the bandwidth or sanity for that), and yet
> there is more and more.

Hence why I use patchwork. I tell people, if they don't Cc'
linux-trace-kernel, it doesn't exist for me. Now for the patches that don't
go there, I still have my internal patchwork that reads my INBOX and it too
only shows me the last version.

> 
> >  
> > >
> > > Because even if it says "all good", it still doesn't have the creative
> > > thinking to actually even question a patch and say: why are you even doing
> > > this?!? This is a totally stupid thing to do, you should do it this way
> > > instead, or, no, don't bother doing this at all, this is not going to happen.  
> >
> > Agreed. But I have stopped having to tell people to fix the stupid things,
> > which AI has been good at telling them about. But at the end, it is a human
> > that makes the final decision.  
> 
> Honestly, your recent posts sound like you just woke up yesterday and
> noticed the AI slop problem.

No, I've been talking about this all year too. I'm the one that first
brought up that we need a tag to notify maintainers that a submission was
created by AI. My recent post was about me for the first time using AI for
a patch and realizing that it really did all the work. It had nothing about
being on the receiving end but everything to do with being on the sending
end.

> 
> I would suggest listening to those of us who've been dealing with this for
> months and months and are somewhat at the end of our tether with it.
> 
> And again, I'm glad that somehow works for you, but all my experience of
> this is the complete, diametric opposite.

Perhaps its the tooling you are using. I've given up using my INBOX as a
patch receiver long ago. I'll still go through it and reply, but I skip a
lot unless I know the person sending the email. Which is why it hasn't
bothered me. Yeah, it's annoying going away from your desk and coming back
with over a 100 email patches. But I use claws-mail which has a quick
keyboard shortcut to select a thread as "read" and I move on. I'm told mutt
has similar features.

Masami used AI to create his own custom email client that does all sorts of
shortcuts. I need to get that from him.


> 
> Sashiko is good at finding the bugs people don't notice. It serves a
> purpose. But that comes AFTER we decide whether or not we want the thing.
> 
> We explicitly have an embargo in mm because of this.

Probably because mm gets many more patches that add enhancements than just
bug fixes. The tracing subsystem gets mostly bug fixes. I probably can
thank eBPF  for that, as when people want custom tracing, they most likely
just create a eBPF program to do it for them and they don't need to modify
the tracing subsystem.

> 
> >  
> > >
> > > Unless we decide to relinquish control and we all can go shopping and let AI
> > > do everything. I pity the humans who would do that...  
> >
> > One thing I've started noticing is the AI code tends to be harder to
> > maintain. One specific thing it loves to do is to duplicate code all over
> > the place. I guess it could be taught not to do that, but for AI, duplicate
> > code is not an issue. But for us humans, if we make a change, we need to
> > know where those duplicates are. Having helper functions is much better.  
> 
> It's so much more than it is duplicative, in general it _can't write kernel
> code to save its life_.
> 
> Not unless it's _entirely_ mechanical.
> 
> BTW I don't know why you write this in a tone like you're trying to save
> the LLM's feelings though? 'But for us humans'? What?

Heh, interesting take on my "tone". I have no care for an LLM's "feelings".
The point of the above is that AI can likely handle crappy design better
than humans can. But that's not an excuse to allow there to be crappy
design.

> 
> Either kernel code is upstreamable or it's not, end of discussion.

My comment above did not in any way, shape, or form, disagree with the above
statement. So there's no discussion to be had. :-/

My discussion was pointing out what AI can handle and what humans can. It
was not saying that the Linux kernel should allow this shit because AI can
handle it. Because what's in the kernel should most definitely be something
a human can read.

> 
> >
> > That is just one example. I'm sure there's more where AI's code generation
> > is great for the current environment, but it may not be best for adapting
> > for later changes (unless a human tells it to).  
> 
> Absolutely ludicrous. Whose feelings are you trying to save here Steven,
> it's an algorithm??

It's absolutely ludicrous that you think I'm talking about feelings! The
above is stating that AI can only learn when a *human* teaches it. I'm
using "human" to point out where humans are needed. It has nothing to do
with being *nice* to a bot. :-p

> 
> 'It may not be best for adapting for later changes' IT ISN'T
> UPSTREAMABLE. It's crap.

Boy, you really are misreading what I'm talking about.

> 
> The human pass is critical, a human brain is critical.
> 
> 	AI + SKEPTICAL expert = force multiplier.
> 	AI + anything else = complete f-ing disaster.
> 
> I deal day-to-day with this crap, banging my head against the wall
> wondering why I'm having to put up with it.

Unfortunately because it's here to stay. We need to come up with ways to
handle it. Banning it will only postpone the inevitable.

> 
> Then I try to give input to AI threads where I have to SHOUT to even be
> heard while people pontificate about AI this and AI that.
> 
> And then I come to a thread on something I maintain here
> and... yeah. Really looking forward to some time off quite honestly.

Please take some time off and relax. You deserve it. It really sounds like
this is taking a toll on you and I do care about how *you* feel.

Cheers!

-- Steve

