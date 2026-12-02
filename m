Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1D080606A32C
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 19:18:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mAnOhtya
Received: by kanga.kvack.org (Postfix)
	id 2A4FA6B05C1; Wed,  2 Dec 2026 14:18:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 234096B0633; Wed,  2 Dec 2026 14:18:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0F6DC6B0634; Wed,  2 Dec 2026 14:18:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 94CB16B05C1
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 14:18:28 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id E71A414047E
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 19:18:27 +0000 (UTC)
X-FDA: 85500004254.21.FE208DC
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	by imf28.hostedemail.com (Postfix) with ESMTP id 23F0BC000D
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 19:18:25 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=mAnOhtya;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf28.hostedemail.com: domain of kayracizmeci@gmail.com designates 209.85.128.43 as permitted sender) smtp.mailfrom=kayracizmeci@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796239106;
	b=gL971X0kuHpejn/ufTvtveKelhZUo8O+/Q4kHscqxSpVB5MR1uNJDNW77AB95vRJCjV27/
	ZOTZ++57CDte6Em5rPLmfser+N82TMORVrj4t4rkk/jnri4JiNPJXmrIfKEFH2IObNUIvF
	Ww6VBbYLBNLErnGk1XY4dXYHKA1mqhw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796239106;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=32N8w1MJvQTGhte5hOJQCDoXrM4LHZ6nMXbtaCa1U6U=;
	b=N3O/TCdy6MoCT/ML1QHysXTzorx8tniXNybOO5XYsCRfxX9SPNDHDMn3r1NCCswYsZuAU9
	JJcvPM9A3Twy+V//9orv2hGdZ8LzLYiP5oyRTWPXOJvp9MWXTcoWJ6uyJkzFu5kmySr7X9
	XS6+b1g2M6tcLVpjIa+pduh7+tW58n0=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=mAnOhtya;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf28.hostedemail.com: domain of kayracizmeci@gmail.com designates 209.85.128.43 as permitted sender) smtp.mailfrom=kayracizmeci@gmail.com
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb66245c51so8464465e9.0
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 11:18:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796239105; x=1796843905; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=32N8w1MJvQTGhte5hOJQCDoXrM4LHZ6nMXbtaCa1U6U=;
        b=mAnOhtyatAgj3j3Zr8WqlevDjTX2Y1hqAof8nSyAbEmL7GnwUp8aIqyIapPk2WGNn6
         xvib+6wdd+e9or+wJLpo+zoEFNO5GgXbPeif1uiwwrngFsD9ep093iZyRwHZpTE1xUuS
         rP8zKc08Mpw1Wn6oKKz9dcuEw9eYo6n+/JoLIhx4t/YMGFmvtFaT62eRFI3U1ZO5j6uw
         Arus3FxIaEp9YWRyqOpj5H3COwH4lTaJQqmYQHX+KV51H2lTP2E9VoVwpRtxhOMFDTuJ
         0PGHE/ZE8TbUA00tE0Hot52rozqIo7mxuwBHBcUh+JUcnt+J8wVZ5eDc5z37mw1hXqbd
         jyPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796239105; x=1796843905;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=32N8w1MJvQTGhte5hOJQCDoXrM4LHZ6nMXbtaCa1U6U=;
        b=gN4McP+4n+8PJis0TIHsQgSsKxMI2wLu8Mxshg/h0W65Z/YUNo56cEYCpOydKN4VM5
         XxZSp5xwFpHPFmB4WWJ6i0KK0jQmggcWcilqEa5/6VcAG5L1jtVNcXJ8m6eWd/FHwPWb
         VgCKWFZBUJNyjKWA28mB+dPr1jH3G89AdP4BwAeQligdzvb3V91/RDz6mpVIgTASHQ6/
         YnPSi+4dmgxJv86jCkqKzw5SQctMkrb11gp7FU+TYIsYmxvyhtu1RRrT+2vLWBDeouqf
         /H7qZqdz2eDCJeThO6XBdGU+8uVPky/MdCQImE2aTA4E0opaSTbbB/XGwqdnZAlKmW1z
         JTqg==
X-Forwarded-Encrypted: i=1; AL+hErGa4XWlPBj8Hhvf4ktSeEtFD9UT29Jh/DM6DIJHn3J9IHBbgOihSLIr3iOlWVDIt9BvWEd+NX8lxw==@kvack.org
X-Gm-Message-State: APuU4Z8cVeOrGKdqHi4sRr1+5JhAKjTe5OXf59ofKCbt4ar5Wdfx3aQf
	XQqYtpsifg4we0Sw1sGOsHupOQzTQhrMDyidNtYOQ/z9o0PwPfu7wwA1
X-Gm-Gg: AZFdTZc/xZ/6LSq0UFleQaDLc72HSk0gx+kRAxXsFn4BW2xCbFsGCB6D7yRQ0WBZrHl
	/UEfYFPoCmNBp1QasenHhk1QqZ/EQBu7lz/AbCjG5ACHxqnyn+HbNeJNSs4NRBsyE+Lf14ehWbE
	KGv5C4x/rRlSpp9xmjNq3oFaONyWp+IKMeAD4b7hCKMxY/eGFAgKdS8FbgfrXsWZTUHCq3fBWwe
	Im6KJ1iPaGeoA70lc3oSg2GZJX5ouoGuS/Sx6yd1dWzmxM0RxtiQJWjGfttfQ6l3K5Nt+wgxt6n
	poKRUgHG7pWuU/cIwbGqHPffWSr3zO20NWjZFVTZ9h1GO93MNfQyFXvH5knBa86pkRlkJKezSb/
	eqEj4y8L/3Boz/itDUsifBrP39wUlxgdDnbzBQGyA6AT9091qR7lXbm/6sgHQob2Uiz/gZ47DzF
	J1ht4+/nI9SEIEDsxJoq0q8SOeErUfCNXB+PIOBvLigJOBwcrKVTwbiKU0ACkepm3W7w6aculay
	v0PJLABzLqZaJlhU/m7XWWy0OWwYdtSkz7xdl+wiSyrxdQOwoK3ZAiHRy/tkWFl5d7QZ229iGCk
	0sye8MaD2kndChdae3t1TlyTBn3PBxolH3DiH4FIR4tHMX9QXAgXDjYm
X-Received: by 2002:a05:600d:7:b0:4bb:a9f6:8bbe with SMTP id 5b1f17b1804b1-4bbe0d4a495mr248855e9.0.1796239104492;
        Wed, 02 Dec 2026 11:18:24 -0800 (PST)
Received: from scheduler.schedules ([85.100.65.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0055020sm15249685e9.4.2026.12.02.11.18.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 11:18:24 -0800 (PST)
Date: Wed, 2 Dec 2026 22:18:20 +0300
From: Kayra Cizmeci <kayracizmeci@gmail.com>
To: Peng Huang <penghuang@google.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Will Deacon <will@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Waiman Long <longman@redhat.com>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	John Stultz <jstultz@google.com>, Suren Baghdasaryan <surenb@google.com>, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, 
	linux-rt-devel@lists.linux.dev
Subject: Re: [RFC PATCH v2 0/6] rwsem: priority boost for holders blocking
 high-priority waiters
Message-ID: <axBeZylFHcLfAt1u@scheduler.schedules>
References: <20261201062738.1047159-1-penghuang@google.com>
 <aw8ixo21YMqkLQe9@scheduler.schedules>
 <20261201211018.41673-1-penghuang@google.com>
 <axA_8qPG-WBr9t0l@scheduler.schedules>
 <20261202174912.648822-1-penghuang@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261202174912.648822-1-penghuang@google.com>
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: 23F0BC000D
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: gjyk3d7a4wkiq8htwqs6gjcj6o5996i5
X-Rspam-User:
X-HE-Tag: 1796239105-947829
X-HE-Meta: U2FsdGVkX19xuCaNvStBGbGngkIu1gxjZbcnEtpBFQbPt0C808NmMrGTN9Fxnx6521LfM85sMBnUUkOtBjOZxcDR3OaiqSPLaIYYIqCP/ZiQNzjfLI/YGtlgA0pbxAY+3j2Ni5us4zSE0TBdaOTFST1b/efB3ntFTmgufvVI6H+qhXLkw0wPqBjB5oPQI5A1bdvy//xEOd/690Pe5i98JROzm82PR0RYjHmW+s/W6RjNoAnUFftsA3DkEIhIeCQQd2/pRJ6f63cIzI1nTPGZW179yLm954A0OpMJUnsKsXYH6vmDKu0WFdUmVBYHcwAWVEc+G6/lmMkl9x+8ndQr2DLSX7qA5HAzguRCZBxCbd/uu6j9+d9ZTZchG+I0xbnm9ZD390QqsGcARhhNLizVzqvMSAK5KSaZ1NX2J79kjHE2GpCwpzPoqsA2zllRFoz8xHbGmePe1gPISB6ulXoi6iGjrg10tYrcGfUGOCnNqSU4bSUFMHHNX4Q4sjrrb4IB9SEPVRhGaMZHQH7gjlIIwh5YYCBINbVFmKceZBNIu2+jXI47L/X3T1yYcWLZH9sj3bWAF4PlKE2sNuCvOrzqAjj6TzNpEIA3ArCDC4y8RZuH+qgCz0VCCYyBChdy/NtOgFTagww1BrK39owxE7h0WCoqaeeQZC7uzKgwEooPjVJpxoWexJokF2HAEASZkCLiNBl0M8VKA9v5FETD4JOq0P26J4j6YHWa0uk7MsO9Pk3nqFuueZBuqli2yZda5IhXFN7Tn62ARu8dVjuIaEkj4kbbm6zHREA7BhJ4pYR1PETBG6BZu4rnCoDGvLYRvBrr4hWRdxz/Oryz9jRUQvt3YCEDU6InxK6yfKPS5OPjlbAgcylkaPifdirnWawaZjHPgOmBCYK3zGg7Or9s8KIlKNC+V+pO1zsDgkLY4CChb8pLh251STV1IZdyE+xKXq6QrZhwlhg5RmbsYjQbH6u
 y/6Bve4a
 YhDDldefLaYSWCBhUbjHtrsx6Fcr0+AMq/cFxbzuKhXgqHsknNN8XjHkcuN7BzY+zhxoWqqC3SVTVV1m6lsoEU5+5PEbETGj/h7OT+Ye72vjXaUti/ROB+hEnRCzuX5dtmOGDoTx44fo2fJdrqCKNq6pTbYQtw69Taz+HJ3OcZL/+hXJxNErHYgqSukvplpmv7gmiTYQlaiGiv/ngjaMKK8kIXaSkwkCnyXB9ov4p/nfVxw2/Rl3AgYwoHBb9D/Tq+MLe9ZOW0MhJRW1/RNJHNC0Sy8wx5vCKBvnCt6O7UDbxj8XQhiPo0v/ZNQS+J7pnXKFKLEict6SEuXyZVTcqri1db+8+hNVx9ZC1hwdBbEOBzqTgo+lOo/1tQJZ9vK6r3UX+Xw8G9UIByl+O7MNtJtq828FoUMZUR3lgHxaZj2q3IEt7pXM3tFCyI3ac1O59JeD0489pPBSpl79/Wt5V5pwurTeRP66XjBG1Lj77t7hpOXMWH/kMNzIny1Nq8MZJH9SD/ak57rMlpdlwWsLCi/UQYYvFSemfBE2ceE+7V2ReAB58AbxcZy9qbdDVaEQLLx04exO0mxAfqP4HQrMfp3/42k7vrwG8sqWzCYpUJvNX2AR+Wmpsl5VRSg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 09:49:12AM -0800, Peng Huang wrote:
> On Wed, Dec 02, 2026 at 07:39:16PM +0300, Kayra Cizmeci wrote:
> > Can't we select one of the readers as the owner?
> 
> I thought about that too, and ran into two things:
> 
> With a single reader slot, overlapping readers slip through: if reader A
> takes the slot and reader B enters while it's taken, once A unlocks B is
> still blocking the writer with no owner recorded.  We'd also need extra
> sync in up_read() so the owner task can't exit under PE.
> 
> Keeping a full reader list on the rwsem lets us hand off to the next
> reader, but puts lock/list contention on every down_read()/up_read().
> 
> Happy to hear if you have a cleaner way around that!

Nah, I don't. But then I'm not so optimistic about all this... :-(.

Look here:

TA waits on the lock that TB holds. TB has a weight of 1, while TA has a
weight of 99.

Now TA wants to run early, so it needs to donate some of its time to
TB so that TB finishes its job earlier and TA runs earlier.

But you just raise TB's weight to TA's. So now there is a problem, no?:

TB runs on TA's donation (weight) but TA doesn't pay anything
to make the donation. Normally on Proxy Exec, TA would pay the bill.
While here, TB does. TB is running early because TA wanted to run early,
and TA was waiting for it. If TA didn't waited TB there is no reason for
TB to run early. IMO, it doesn't makes sense that TA is the only one
demanding this, and TB is the one paying the bill.


Thanks,

Kayra

