Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5AC68606A334
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 13:37:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e1TljaBZ
Received: by kanga.kvack.org (Postfix)
	id 6E09A6B00EF; Sun, 20 Dec 2026 08:37:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 691896B05B0; Sun, 20 Dec 2026 08:37:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5A73C6B05B1; Sun, 20 Dec 2026 08:37:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 3B3196B00EF
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 08:37:27 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id A03D11210E6
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 13:37:26 +0000 (UTC)
X-FDA: 85564463292.08.058D18C
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf21.hostedemail.com (Postfix) with ESMTP id 089811C0013
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 13:37:24 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=e1TljaBZ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797773845;
	b=CWDONqg2KXQS60dBhsgP/Kg558FOb2eJ2AVs00I9pbywpYd55jJnOkKPwZu1L6mWQHShua
	/r532Sz92d3IDWZnrGMT62BJSwVjF065LVV25+6KlEttdppJPrKKaAN+4nZX5kGTvoTL6R
	eofPpHBrrBifAXBY8PowozzaUEn2RZk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797773845;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=U644ya4RDiJ+FBAhBwLbVrwcmMYcSfcykps+H5SIbfk=;
	b=5r71HM4bfiTpNv3nvdzzTCXupn6u+reB8qFwIa+5e2tDewj+eZTUY3hd6cusH+BcWUL3/G
	yfCwhXNwnebjRhnJISCkOPUk5ygo+fORxZSpjSapLTRt9aY1YDz9sHEnOekc/oXBj/2vyr
	GKO9sEqv/u0TzPWD2StYb+wrVt7PWRQ=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=e1TljaBZ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 38DF960D30;
	Sun, 20 Dec 2026 13:37:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB6BB1F000D9;
	Sun, 20 Dec 2026 13:37:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797773843;
	bh=U644ya4RDiJ+FBAhBwLbVrwcmMYcSfcykps+H5SIbfk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=e1TljaBZABEc5N2z9ZRtyFJCvQu58BeF9DAruQr1mGmzab65+zKsLejaYJbiZyraP
	 MAd7l0Mnm1pNAkbyNBzRDMWHc11VM0jqZSNK889gK4UZZMJXxEJfP785o3eFsdKlvI
	 hAnHY/dCyzGfMfwyvYBOb1nbz/JV+hqjJSs1wgt5ArKn1A9gg8EqWgaRYsqXH4Rr8N
	 oRpWoJTYHOZDkDXLUfkQ0Yhs/brXWsQ2X8maCGuV/GW5Y7E7FOcNQ0U80F1CSv8sJv
	 hod9z5Xio98EO8sgLbEH51Aw7rwkpoe4dbhZlm99kbPbBpo2ANHw3OsCLMaN8vWuwH
	 REd33+tKwRVfQ==
Date: Sun, 20 Dec 2026 14:37:16 +0100
From: Christian Brauner <brauner@kernel.org>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, 
	Peter Zijlstra <peterz@infradead.org>, Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org, 
	Josef Bacik <josef@toxicpanda.com>, Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org, 
	Thomas Gleixner <tglx@kernel.org>, x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, 
	David Hildenbrand <david@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, bpf@vger.kernel.org
Subject: Re: [PATCH RFC 00/10] lockdep: don't allow page faults under marked
 locks
Message-ID: <20261220-allzeit-gastgewerbe-trugbild-02806702af73@brauner>
References: <CAHk-=wiQFc7A=Eyzr0Ua82mPoDkdvh=j_PwbXp1dy+45NpUixg@mail.gmail.com>
 <20261214-relikt-mahlt-entzug-3b9aa0297eaf@brauner>
 <CAHk-=whAPMSs+1E=q4YWuek9JNNgh-ECNT3uV_dve9BuKetqaA@mail.gmail.com>
 <20261214-privat-gepard-beunruhigen-2b625f5924da@brauner>
 <CAHk-=whxFoJnzA8hTBxYnJ6DAQFz65JjunYQQe1r-rCTyJQzcg@mail.gmail.com>
 <20261215-viermal-tonfolgen-wertbrief-c74089a9b28a@brauner>
 <CAHk-=wiga0c0GSkx4ZEGN86BT=aE-83K9Pyy+u-==MavJuhPtQ@mail.gmail.com>
 <20261215-degradieren-barrikaden-beflissen-1e23cab20140@brauner>
 <20261216-verbal-kakao-unbefangen-d31537778a62@brauner>
 <20261217120203.TVg4xz6O@linutronix.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261217120203.TVg4xz6O@linutronix.de>
X-Rspamd-Queue-Id: 089811C0013
X-Stat-Signature: 1camzczikamfqdfzb6pfw7kpfhajhn94
X-Rspam-User:
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797773844-700401
X-HE-Meta: U2FsdGVkX19WUwPAkBws+5cr5OBHXfpNqmk7cUn9vtt4m1jsk2ECnPMX85vEWdLbn8jSV14FUcLnodTS2LcY4A9XPbgdJQWkgdJwYE1iC1/BW8tLYhmc6GwurOgRM94sDwOKnh0R+7cqEkuN/cIsNbkUQwRAhENmB9E9xPHjbGuxohWnzmnldcBTet5hJrf1v6umiOyos1jbejUmW+vwdatvdDQHzp9FM6mL/gE7AVyCy5IPovG1qeqHH7gCKq/PsJWh+Jqv7w0PGHi9kZ+5mxcX51Du9VvyxZQapMWf300HRJi+Ut+crYpjPFAfOgzUUyRuDQzZ1MYNGcjelHbTA0tgwbI3qtPihmTMIlt11Rr4Be6cuEjVtENaS2uJbrwKvzbZG1GZYKUp84/HIL04hrYQuDU4ppnjtWfk9+9QVYsqsy5Q/ZQgMjWGTON8bNoEpRI6h/MSxjEA7jJsfjCRucMqWSC3eCvcAlzf8+7iItKMzHv8HsHPgmrdMFLcNA17F1oyIZxYabE/9oybH8q6oUjkn1/CCQVh6KGNCIUi/c0higMafaW8WJYKBwICN8oMN6z3J1UcjX40oGIxWads8dukmt0QOOsBD0uH3w36Ixraw/JUstHSxHrMgpriJm9YdQ96lweQWnHXnH3ZN4jBrm9cn8H0bht359jD9UAseMiOuvSS4AoXh0cHroTkgtYWFOgVmzIQAv8gmAzSusNrqGHykUN6lFbQgKIXbFgppvbDPic+f8R0e4ONUc27uetmSq4TUUmE7Abjy7Th7sqeLNY/FsbZkmMvvbVwRjltCpXNdPzNuPx1i6pumX2kTRRJ9fCAf7KVvveIR3CltOqkqrsaixUXKERYyulI0fxHS25LpVYKlDv4ZUzvmCRQFcC+K0EoiJsg7O39ltWOYoCVdaPv0RvcxnuQshxh07QwY3BHlofhuEqXdl/75gtqslvS0ChKDdmsDW6JKImnWuB
 QRpxBcMz
 5fhpglXCDh5yOcSKymMscqsn6jozw2r2P6khqRn9EzMVHzvZrv57fh0zLwXcsvyaTO0Vf27bWQAUA4U0MyTktlSYFF6FHrawbzDcP7HH4dqPtmqoSDOqWMZcTJtAXOlPtmuffuRbJ+KJq8me6ArEV93tWYtXoDRmxBqFpmX1sAesEy1A+vqpb4HqustH9nfwWvo7SdGePiMrwpAareGG4pz/8i1wrxu/WIvL9MYfHGwmGqkt7zTOdF+EFvEJywy56eTHjWNhE9/7zGvYz6jPhSyv52iWn5mJN20bLxxSVE4eD29URo+zGVQ71w0MB66WF7Z4QGiVv19S54z/nyWHgwOJHjh9EN8URRs7rqbx+7I5LLYLQ0tCt/Qd3pINJ2YtwXMCt4WgRpP/dTMo+3wI9cP0kukp+MFDGvyTHL+3hDpgYjJbO26JHzYk08YeFD87axC6BHQzPVyTOzpLtbs000QG4QXFWiT+DylBipwkMIiXLevQcpHCbQQDrwH6cdy1BHogeRVECtP26OW92xsxRKFnb9Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 01:02:03PM +0100, Sebastian Andrzej Siewior wrote:
> On 2026-12-16 17:07:32 [+0100], Christian Brauner wrote:
> > Fwiw, I've PoCed another approach that allows us to catch this at
> > compile time using clang 23's context analysis. It's quite obviously
> > limited to one compiler right now and a rather new one at that but it
> > does catch it during compilation which I find quite appealing. I guess
> > we could also do this via the script though.
> 
> I was about to suggest this while started to read the thread but you did
> already. I take this as we don't proceed the lockep approach any
> further.
> While context analysis is clang only it is a bit better than what sparse
> did and generally the preferred way.
> That lockdep suggestion would be probably limited to architectures
> supporting PREEMPT_RT (due to PROVE_RAW_LOCK_NESTING) while this
> (context analysis) does not have this limitation.

I'm fighting with myself on whether to push this forward or not because
context analysis is still limited.

The ideal is this:

I slap __might_fault onto copy_to_user() and then mark some function
high up the callchain as __cannot_take_fault foo_me_foo_you() (dumb
names for the sake of the argument). Then I want to be notified about
foo_me_foo_you() being held around copy_to_user() without having to
annotate all callers of copy_to_user() as well.

But we can't get this. So the only option is to annotate _every_
function that calls a __might_fault function which sucks ass.

If it's confined to a single file and doesn't have external callers then
it is feasible but if it's a helper available to multiple files it gets
ugly. So I'm not super enthusiastic about my current solution either...

