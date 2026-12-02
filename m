Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 41B7D606A32F
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 17:49:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LVS7ucaS
Received: by kanga.kvack.org (Postfix)
	id 4243A6B05CC; Wed,  2 Dec 2026 12:49:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3FC196B065A; Wed,  2 Dec 2026 12:49:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 311626B065C; Wed,  2 Dec 2026 12:49:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 0B0A86B05CC
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 12:49:18 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id EA4C440417
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 17:49:16 +0000 (UTC)
X-FDA: 85499779512.26.95ED481
Received: from mail-oa1-f72.google.com (mail-oa1-f72.google.com [209.85.160.72])
	by imf24.hostedemail.com (Postfix) with ESMTP id 3127A18000E
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 17:49:15 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=LVS7ucaS;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf24.hostedemail.com: domain of 3GVoQawkKCG4bQZSTgMZSSaaSXQ.OaYXUZgj-YYWhMOW.adS@flex--penghuang.bounces.google.com designates 209.85.160.72 as permitted sender) smtp.mailfrom=3GVoQawkKCG4bQZSTgMZSSaaSXQ.OaYXUZgj-YYWhMOW.adS@flex--penghuang.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796233755;
	b=QVGORPtz8gB5lpYZWOg8YWcreXgXxhU+z66ec9XiRGMm5+l9WKiT18kF82QXvXxSgJ2Aqi
	ldqZ132Jz60KBj8HTlCdGHWS2B9ahHsqaRKzzOvYaJ8umnnmzJPlAcIRUMzvnGkZF+4Iqj
	U04KKbZnWnpueTbeEX3sjEwS26Cx0lM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796233755;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qxRYVwuWYYJ2iEBW1c+U+gS1S4dXPRyDcYbrTpAFpjY=;
	b=Pziha8/DDy2md2jsLCqfl+TTwIUg1ugnqun9YD1BjiZ3m3eRCjRLADTdgX8rxUeGltt7Bv
	wSZGpP3g00DctiUve6i1NHKMIfqYsSYmw3BVpT+pyBuN+vEZ0KZcK5oY2pevtBliJqCkPM
	WmL1eRpvUdicMy5AXxKJfq+41oZbTjA=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=LVS7ucaS;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf24.hostedemail.com: domain of 3GVoQawkKCG4bQZSTgMZSSaaSXQ.OaYXUZgj-YYWhMOW.adS@flex--penghuang.bounces.google.com designates 209.85.160.72 as permitted sender) smtp.mailfrom=3GVoQawkKCG4bQZSTgMZSSaaSXQ.OaYXUZgj-YYWhMOW.adS@flex--penghuang.bounces.google.com
Received: by mail-oa1-f72.google.com with SMTP id 586e51a60fabf-466d41a1d9aso10368695fac.0
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 09:49:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796233754; x=1796838554; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qxRYVwuWYYJ2iEBW1c+U+gS1S4dXPRyDcYbrTpAFpjY=;
        b=LVS7ucaS5wvPe8J0d+G0BHjmxfax6aTY821bUTymtNAncUN6AdcKU4HR1ER4dsY7tK
         8I7aEgaNnAdRfNT3NaYfHlfwCqaxBm6UNp0f5Z6NkWBvcYWzQiaElL2aFVxCud8OJQhT
         erK4NuoZHVj0TKNiqcLY7a3hrwei0zS1sftTFyMGZzySg+kWrfyAEujmF2nN9ENlx1+T
         28gqYiVrQvL0U8yivPluXHjLtc9eecNXXk2V17gU4O7+PpfC4NRh8ZOA/VehkoZBvyMP
         vtr1D6WXMeyb0dN9mdVP81cS1WbQbMLvRXk1Y+DEOYbiaFRIpqX5oKRZeXFr2INZRaue
         0TPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796233754; x=1796838554;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qxRYVwuWYYJ2iEBW1c+U+gS1S4dXPRyDcYbrTpAFpjY=;
        b=tX+88MGCgcOt5cm+Ip1NtIN/ANKTeti/9MFCT8BhoBo8RSuT29TrAMDd04Yx1Imf3y
         VynfjKmq9X5xS9ZbvTGU8puUnyMOQ+zptPyGIcd1FnSt5Y3oFVVD4HNPS0krtA1IhpVx
         mXWmsYnnBBOBrSqQw29/Hh95VuCyObgwF6Ep+hPsR/ajrZYhU7jTEIVcdxSWmXVKzXKv
         o0Yb/i2dAudAIdeDZiKnwI5fDNDVAdayTid1S8U+ahv8xxNRal9jVKWiB45JQ99sw3PR
         eHG1AHbaaaXJaH0MJlsKXVFFaVJxJOluLcmFAweLg4/WPjTWyS0ztqfx4kLsAXzJKw4/
         h8Ww==
X-Forwarded-Encrypted: i=1; AL+hErEkx9iHDbEvBhzSL9dAAJrUGYxxqrBaqs68pfEtVY3sP5oGTAMR1jor1xoVrRrvPEU4zcP8q+EdJw==@kvack.org
X-Gm-Message-State: APuU4Z+rPtxfkU9mjVv+dLac76vzXU+vamDmzbWcPjB/+sreMKaittap
	AM1gPVvErFi3ll4zc1vOgIenm6y2LMEzqs7cKau0CAa0u8Ddu8Tf7Sjih5pCDKPT4XmbjqNXF+p
	qSs+uKQiWDWdikK/x+g==
X-Received: from oapf31.prod.google.com ([2002:a05:6871:71f:b0:4a8:57aa:3e44])
 (user=penghuang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6871:4726:b0:4a8:d5f:a1f9 with SMTP id 586e51a60fabf-4bc8308c4d2mr41252973fac.30.1796233753699;
 Wed, 02 Dec 2026 09:49:13 -0800 (PST)
Date: Wed,  2 Dec 2026 09:49:12 -0800
In-Reply-To: <axA_8qPG-WBr9t0l@scheduler.schedules>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261201062738.1047159-1-penghuang@google.com>
 <aw8ixo21YMqkLQe9@scheduler.schedules> <20261201211018.41673-1-penghuang@google.com>
 <axA_8qPG-WBr9t0l@scheduler.schedules>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261202174912.648822-1-penghuang@google.com>
Subject: Re: [RFC PATCH v2 0/6] rwsem: priority boost for holders blocking
 high-priority waiters
From: Peng Huang <penghuang@google.com>
To: Kayra Cizmeci <kayracizmeci@gmail.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Will Deacon <will@kernel.org>, Boqun Feng <boqun@kernel.org>, Juri Lelli <juri.lelli@redhat.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>, Waiman Long <longman@redhat.com>, 
	Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	John Stultz <jstultz@google.com>, Suren Baghdasaryan <surenb@google.com>, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, linux-rt-devel@lists.linux.dev, 
	Peng Huang <penghuang@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 3127A18000E
X-Rspam-User:
X-Stat-Signature: bqhduazj96hip4qon1kusphrdtpor7uw
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796233755-32157
X-HE-Meta: U2FsdGVkX18vMmLYWu0n1aVEsb/Gf9lGfyeOrNZq0O36nMQWQO8j6TiMwcEyP7Wa7OnF1RL3XoEd2y2HE1LauErOJhVYNZGcZEw3/xmCZgERcVZIEwGwhFVBVj7lRHXlR1qnYgu8QEaYoV2E9kiyAD0R2diLP0OAisc26As09PnqjocjOyE4Yo+qNOc9lBOw1Rht+vUUpqUHIFULyFXXiMROqMMUydk1aldSfD3QbtVeLJOzEW1cj4/k++/1ZM0Xl0dhYcasKhLmXltnfFzoDudL3Y8POIajePRp0ftZfNsg7ig8aGU+MroQKuguPORWa4C1URXB9d3etrNfuFyDLgUxTAb4SgP8vnsPIxEwC1iCqE+MOOFjTLMkqiWeN3jAvczG80Nxj6hiEKzIp8H2YGskp0GCXz9zscvCT8F09ufg+IJwkkwXL9buI+sa6JqIBZrjQdmrMncHojW9SyqmdA+4rRgvja2OgLQb31diKH5Smb8L+gUMJ+dZh/Y49/jWt2uoI9FA8RvoT6t6LHOy3ERf/IH73Qw32fwP/1lui5Ezr3C9bJaiF+CzDvukUQ7mAdLuhYbrazhXPRbWm6qHY/QQiG0dYouSXs15aHsA6kH6I8M6jHCWi7a5UmSmd2XtXcO9SZWtBRUXMwsZIOvar++s41T+YWZGSnGVVvWWwQEnDng+CeKNJcwarUtuwNNqfOJD5aHY7OK1Fs6AGJ481MzDeUGe/ropCXmcEEmOdJB1cEyAwVlXeiQ/Em/IcgCwgaY2eJzuXZbNAlcoiGIGHjZq+vRM4Msd6q9KRm4KdPsNUKQsWdlX2T7hAxx+bzKIk9eCfgCY+5dyCuDwa6YCT3wyxyFHV3DLe4amq72DBZiFU1ZQIo7jT/Q5okgY7lYyPiqx6SKvYeSuh8RXdm6wuYdzihXWyXjWYMuZRdT/PkLhEHpUSkWe0Kxmfw1hZdMwMFvHYB2xYKI2JtmLZWJ
 0wxMzoki
 dzMdKbji3CSegjFQ1B5OV9Xh4buiJg0WiH4RvfCWuQ15rnTKU8pIBZNurcKPbO5BEHRuIQXoYIj6zJ5kEdp+MrbqH1P0RFX7+2FJj2RKbmPU95CY435L4cu0+YdDmZqlpDSKcmYD1AihJ83JMC+z6S5Q4/Hz3/rSrYIbWoNMOblBPBxGoNql9O4nw4L40OTaqdXsZ11oy3uQqzN19eFr73lKGKSQ13deq2ctOhgvE3b/jgFnrhWjrRWDBaWhzJVpUAIXfCLmPv5AFk2r6Wn1iSaH1NjPZ2UFr+kTM+aAgZ/sNQZpVhYTWVOrMupQIZ+XzaFAUa5v0JguBNcETO2qFcuARgA3wq4+6dCu5wCZeJW9dogtyAETvFb8crChKA52aA6mQn73tYZT2dqYGKq11GWlx2nolYGddyf9n//505r8t/UM2UbpXkkKfxlvlxlZ/tpjsacbRmbxpryvNhEZEka7gxIB+Ue+LomFhYtnS25xhlVPbZDbrZeDtUbBpx/RpQXMiAaxeXwqyyXztzRU31a8YmwfLtWLhRHOnxbYNNRG5FPj0hoYkNiDdEgjUfAaSLbmCoe+/mzoCQQTJv+sGnkrJJVp6uXrE4WtfMMG8errE237XlgqEyDDHK9q+F1bfZ5k7Na6L6C/bNQPuo40l1LRXdQbaLshtKIuR4tfi/Ji8xq6qCsypYy2N2Onqrlav745TkaqrauP1flV+AUUxVAW8zbtrWAa3NWXdGA9XnLs0n8ZmrRZ+bUFSrWkGRgKjyePj67QPsxSPqDdRJYeAql3E5EcJs1XvrrH08kW4/OUpDZw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 07:39:16PM +0300, Kayra Cizmeci wrote:
> Can't we select one of the readers as the owner?

I thought about that too, and ran into two things:

With a single reader slot, overlapping readers slip through: if reader A
takes the slot and reader B enters while it's taken, once A unlocks B is
still blocking the writer with no owner recorded.  We'd also need extra
sync in up_read() so the owner task can't exit under PE.

Keeping a full reader list on the rwsem lets us hand off to the next
reader, but puts lock/list contention on every down_read()/up_read().

Happy to hear if you have a cleaner way around that!

Thanks,
Peng

