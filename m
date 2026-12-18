Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 30683606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 12:35:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iSUHgX6n
Received: by kanga.kvack.org (Postfix)
	id 11FA36B05CD; Fri, 18 Dec 2026 07:35:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0F8D96B05CF; Fri, 18 Dec 2026 07:35:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0344A6B05D2; Fri, 18 Dec 2026 07:35:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id D96A86B05CD
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 07:35:36 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id C91BD1206D5
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 12:35:35 +0000 (UTC)
X-FDA: 85557049830.21.498A29A
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf28.hostedemail.com (Postfix) with ESMTP id 32A35C0017
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 12:35:34 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iSUHgX6n;
	spf=pass (imf28.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797597334;
	b=8YKYH9Lg+1tzaWPXP6UAz1TaLQGvSWJ85uvHOBQyTCUOP3if7NISQSVsHnrpE/5jrxJxO2
	q44RRMxh/PMMhcMjIYvdbfJHsQYGDX3mWEZ1Lw727pYZLBGDGjjtujp+km81MH3CGA7QIA
	WmVXgMSdC5dvZafKr8/3CXnyrghiWl8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797597334;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CRst1wnvoc7MLwnQpOVUw8EusMy6/f6UKZzlQSo8+hc=;
	b=UNuciI+yjoKRILkUKalm5BCcbzkfUUg3Oj7yWANWGncG9ZZfCdIlcWOxHCScohZRs1P52+
	jaT5ILxjJr20eEytabfVOD9AXlNqCK6maKrD7jDNbORxN/T/gKI3Iomxqkgp1SDM2hPkOS
	nN3RHh4OOmojst3OHABrMMwTlQnnY2Q=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iSUHgX6n;
	spf=pass (imf28.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 688B24135C;
	Fri, 18 Dec 2026 12:35:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9EA91F000D9;
	Fri, 18 Dec 2026 12:35:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797597333;
	bh=CRst1wnvoc7MLwnQpOVUw8EusMy6/f6UKZzlQSo8+hc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=iSUHgX6nhLI/Yy0LzVkH02Ymj5tDmZAPZZbjdZAFHCjKaDb8e2HoZmxPFe5tZD/Ox
	 HCWNCIjMBbnIHhXvr+RumOeUUyIFtSCDNcZOGCJ5YeLbP03i+m5S8+Y45uJVpP+ik2
	 nJaK7lihJ1ojgwNQX5Ngve9KLi4J1d9iQZBIODwWJhG9B1tLs/F9RPcwTlb7e3tgEN
	 FhQRmlOeYuvu34nH6A9OZqXRHhKSC+o4e0nI4kzKpnwvC+W5vAYGYBm4I1ImPkfXOY
	 vRs85PeQh8Xcsfuouhp6metA/glo10VRs7rhw6BhIgLcphMuXSO6Z0WmQ0ZBBbTeMv
	 QfsS0MFYHfI9g==
Date: Fri, 18 Dec 2026 12:35:20 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Wandun Chen <chenwandun1@gmail.com>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, vbabka@kernel.org, 
	rostedt@goodmis.org, hannes@cmpxchg.org, akpm@linux-foundation.org, 
	bigeasy@linutronix.de, clrkwllms@kernel.org, hughd@google.com, 
	Alexander.Krabler@kuka.com, liam@infradead.org, rppt@kernel.org, mhocko@suse.com, 
	mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com, 
	vincent.guittot@linaro.org, dietmar.eggemann@arm.com, bsegall@google.com, mgorman@suse.de, 
	vschneid@redhat.com, kprateek.nayak@amd.com, surenb@google.com, 
	brendan.jackman@linux.dev, ziy@nvidia.com, matthew.brost@intel.com, joshua.hahnjy@gmail.com, 
	byungchul@sk.com, gourry@gourry.net, apopple@nvidia.com, shakeel.butt@linux.dev, 
	pfalcato@suse.de, jannh@google.com, riel@surriel.com, harry@kernel.org, 
	lance.yang@linux.dev, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH v3 0/3] mm: avoid migration stalls when accessing mlocked
 memory
Message-ID: <ayUnQHCBBqsf8IdM@gremlin>
References: <20261216041725.3378564-1-chenwandun1@gmail.com>
 <54060580-ec54-41e9-a89e-5c63afdc5fd4@kernel.org>
 <ayPyoqXi8Z_zhnge@gremlin>
 <aySY0jrZGreL6wat@PC-Lenovo>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aySY0jrZGreL6wat@PC-Lenovo>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 32A35C0017
X-Rspam-User:
X-Stat-Signature: x5z11he4um5ye3y98yscm34cozcwwnbt
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797597334-377278
X-HE-Meta: U2FsdGVkX19iDh+Tm6Zh1qTJei0lsV/dAUt00grNJ8eJZ2tKHcPDP6aCmd5OlmHfSFZ2ZKmjJSfy6catixXvc9+g7TJ8I5X8ZorfCUitHoj0vQm1GCHnBk8zq6APYjl6x1xqYv/I8on16cGCCNh3VR4hj2ofhAZHK4oBY3V2MTxCfj4aFV9ynbUJBOf9zVHD9Bf1GXb7mIV8MDXDiPQOSGnejRDYTKrArKmrWvT2uR6Dunm+gS384Hh3C9SIEN4XCkY9ksVXeDjGbDS86A1ZukS39KxIrRRL8Vk3h6ur9naIDs6QKTa3f8HFhSG5z5gN2AOj6pZzbpPmGXx5FfKJwwuWHVuiQ9/ZrGIMmqoExk9Ew22SuBZhj8SrSWVwb+knSfgpg+TIJrhKg8fqwZ2FldqLy3xm3pP/NceErsLig/QSjYiBn5fKiodbkPdhivlzPk9XcD64EIhDtB2Hca8qM/FhYobKWEFlbVXPmM+vppYsOuWAaoFww7Dq3a7Kx+La8U0V38NA8JEWJsvTn85kC6UN+CCquRoBMnGawK+eaddFTiC5u3Y2HHTz1pgII6rL/5xHoGWu0Ct9BZEG1j6F8e++PqlmpAUPmXmtoPkRxYColI1S6FrrKkXvIH4T1nZsEaqpSghmSiXVQrN09g+3odSYEuhuEEYdAqO7rOvHjcT3GlFCMmEZaMHTtMset3jTFT5EXN0Px3xYTtjGo6WDSx9WI0SkFClk8QMk9q+7iZxW+OLduBJ3bHuGp7wsZLnPN7Rbv4X6Ma2874C00+xdpAH9+OWcH6NzUBpoO/0FTpNdU3+AccmcLi1ZbtEHbvFG+JsKUp525ZCFcdiNbAFZbVp4rqwdaFBL67WcaIuQC7O1VAplZHeOwlzCfGmfiBqfIHs7CCgbOVMSu2RlQXW7Wbrg9gQAaTlR+AnEr1JBDf+fFs3S+s+UbilRTH6lgA/S85sKdR2AUCo6FD6Dhzt
 zfTwa6gV
 uNezZBTqfPK9KjqygV4ed/4oxB2TCu5yIiAi8KIjVppEPnZJl9GJp0b+2YTcDmyuTL7nu9IqZ68Zkt9BtzQ2GcNIbPNl3Zb6lje7YPSvdZ0xkwxMlgvDOs9+kS1wnUBHLWw9rYrr4pmEJVvdRzce+s1wO72ku1MPV1n/ksToMSBw2CDWyXSPuEvUMf85uk2LGThpl4UApYaArLTHymQOJT1LMny0zcrGR6kgtRr3odSnLTGZNdtfQF4sBSVI5MM+s+kUOtrJjtwi0ym6comy0SpqdnzVKFbc2/O7vtLqmhJuuX2FezTAhLvdZW9QEpZPHNSDrovzYk79O0mGvaZTsUZQXdcvO5Z41H2GBnaikJ//uSoS2Z6UMc5vyePsiAI9kjZFLKNM9XwvubM14GcsRj77yZtPv/iovYBn2npXk6Zf1+Y1UvLfi27oZEX0OtPQ9xU3l09oDzXsLERAxQ0i8x3QqkJ8QuI1NUxEWsuS8t/9a6yfa9EX7WBCtSB2WCA8wwjHBz7d/6JmXRORn1d+99NB0vesZYoA/aIaHZX9aE62j4V6IyenIhE81Q9lA6EbPUvfSgas5L+pTJ0M=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 10:25:19AM +0800, Wandun Chen wrote:
> I have no problem with you disagreeing with my design or even
> rejecting my patches. But I don't think the sarcasm are necessary.
>
> Can we please stick to the technical discussion?

I'm sorry excuse me? There's no sarcasm here, what on earth are you talking
about?

I maintain mlock.c, I and my co-maintainers specify the requirements for
changes to this code. You do them or stuff doesn't get merged. Simple.

I did a technical review of your v2.

Several points I raised on that technical review were not addressed in v3.

So why should we bother to review your code if you don't actually listen to
the review?

Sending a new revision in -rc7 is already annoying, but even more so given
the cycle we just had [0].

Have a re-think, an empathy check, and try to respect the time of
over-stretched kernel reviewers, please.

--
Cheers, Lorenzo

[0]: https://lore.kernel.org/linux-mm/78c81b25-b867-4825-babe-329090390415@kernel.org/

