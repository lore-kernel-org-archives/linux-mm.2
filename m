Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EDA5B606A337
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 16:23:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=Mo4WIusP
Received: by kanga.kvack.org (Postfix)
	id 11D5A6B05B2; Mon, 30 Nov 2026 11:23:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0F58C6B05B3; Mon, 30 Nov 2026 11:23:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 033286B05BB; Mon, 30 Nov 2026 11:23:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D50DD6B05B2
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 11:23:14 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 7BE271A0A53
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 16:23:14 +0000 (UTC)
X-FDA: 85492305108.16.411020D
Received: from relay.hostedemail.com (unirelay08 [10.200.18.71])
	by imf02.hostedemail.com (Postfix) with ESMTP id A95A180016
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 16:23:12 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796055792;
	b=NScrVNbJEVi1GroDARz9FdR/TLo21OuGaP5Hc/iAl1Nn0UJ/7TogwT/jh2J+IerS3vnh3I
	5wn0TJBhvSIttIpUvBU7wYFbDEkrhMbdBaUhnONpv9jv2ScG73WepIpzwbBXKt1gbqbf2w
	b9QQMqDZq9AxZrGh+mfhgsYpmyx4Ll4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796055792;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1PPwEhYxEzYd2A+kVzkit13Z4W/Fq1FjgWe00g4urvM=;
	b=7r5MdKMBjv5JUB1S4kO9vM5nHq4bQu20CUCcyFbDKyGzHLUk1Wlo37RHDmocsjBrBpHlCM
	69konYw82JiwsFTtriBvE8tE4hpPl1sb1kVmT+7U3hz5Y9O2PQbu9ORnItQ1otWLsoficH
	rj+IWhzn+8DcTsTwj13XIhJ6k7Kn6kE=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	none
Received: from omf04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id F1334140AF5;
	Mon, 30 Nov 2026 16:23:08 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf04.hostedemail.com (Postfix) with ESMTPA id 9C7BD20027;
	Mon, 30 Nov 2026 16:23:03 +0000 (UTC)
Date: Mon, 30 Nov 2026 11:23:02 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Thomas Gleixner <tglx@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 peterz@infradead.org, linux-kernel@vger.kernel.org, mingo@redhat.com,
 juri.lelli@redhat.com, vincent.guittot@linaro.org,
 dietmar.eggemann@arm.com, bsegall@google.com, mgorman@suse.de,
 vschneid@redhat.com, kprateek.nayak@amd.com, paulmck@kernel.org,
 boqun@kernel.org, shuah@kernel.org, kees@kernel.org,
 viro@zeniv.linux.org.uk, brauner@kernel.org, jack@suse.cz, oleg@redhat.com,
 bestswngs@gmail.com, xmei5@asu.edu, xujiakai24@mails.ucas.ac.cn,
 linux-mm@kvack.org, linux-fsdevel@vger.kernel.org,
 linux-kselftest@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 02/17] sched/mmcid: Give no concurrency ID to user
 workers
Message-ID: <20261130112302.163361f9@gandalf.local.home>
In-Reply-To: <87y0abqp5f.ffs@fw13>
References: <cover.1794932121.git.mathieu.desnoyers@efficios.com>
	<11039c504295ef6ee0eef55981993d8f5d1f40ce.1794932121.git.mathieu.desnoyers@efficios.com>
	<87y0abqp5f.ffs@fw13>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1/f7X7Zj6Ghv4XR5L2UWHJCJb3vYy9CsqI=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=1PPwEhYxEzYd2A+kVzkit13Z4W/Fq1FjgWe00g4urvM=; b=Mo4WIusP7+AtaW1p+itS56J+isaKykw0xwEoaEpJFL9+9uED07LhafvBhRKMKscjuFULFbih9phM+A0WM/m9EzJOhlkqLTbhF2MoT7hwM8VGBrXcXS8USnPwpx+eTeuxIJ53B3ODHpURby15lejs49QgRT4eKFfSqP3G4YvTWkg=
X-HE-Meta: U2FsdGVkX18bPD9DRvVasPu8franoTJOinUWNiPgv2QMA+Njv3AUpV6stbCQQRCcSDbwsPyai2XRjrLKOuRUiyhpH7MBP2aJ2s0KBfU6b1CVPPHm5aSiWy2kARStutsoDKg4WH4ELrfBEcwbyHLMw/hsnEexR/RbPivJC97dok+yOr3/zOWaBxMvvjGg0m98lYqg5sxipSjrtkI1b7a6EIMkFyIJ75qKxegZ4ToIpmh/uk3qsCdscflzEvF4F23SAYIzRgPUNCjqLgYwHdestjDCPVgnhMVRlzEg2XfGKZQ1WAAw83Enn1F/Mj2cqz1/sKC2mTUHkrBVN/QIQPafHL+SBdYgmqNQ
X-Rspam-User:
X-Rspamd-Queue-Id: A95A180016
X-Rspamd-Server: rspam12
X-Stat-Signature: r5us5hx8a658uo6enj1ci5rmfn5q58pw
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_2 autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag-Orig: 1796055783-860768
X-HE-Tag: 1796055792-874029
X-HE-Meta: U2FsdGVkX19MdwKbQMja/gVNZGo0mSQrPgatlDzIMlCinjbEx4ckt3W9rlILXTTyonBHxKPM3CzuD7OXanlAxitA6ghSkU+OgRCmMqyxw1yJ++YBoSuVqAi9pmUb9JXXQbrWGGX0COk0rDt9sthVtZZBcaKQXZpMpV06vkedzYmrkj8OCOGNJ5/Kk4doqo3UQ8HUp/PhHgPCP9RMJIMCeMPOevynrrUyhQtMdEjptWUU/8PVUxfT+thz+h/rAWdCQ6eYyBgHstVLJIG/qyZ2NuOccppDlEeXOo4rvTRKQbKIqK12a1139MowsDO09Mm8+rO+OCpMUpggPSGN2UsTPXiLe9U2eEwK+g2DpSJkDpaIq2iSHsFujYl0hv0eHzXhkLj0RNl2BRV7VHzHzRaNoyYDSkrTMXRM3F56FWMAmWrYIhR+qVzANpJtwmH6QQHZ4Vc8TWqhayXyW9OfeMm/f5YOlIbph5II7mMoBj1J2yQownfk1xvFkVQ+AaNYifXYFSm2iz4Z8PZmj1p1lQ85JHH0H7DI0PmbWvp3HiJAmEds78mh7bqqxTzva4PaKHaZpmyKi7JFLrW1a6PyQN6bo/FcGOI8FrP9KdeQAftI9J/jfR4LJstX/ovuIokCbZbKb6RKK0TGYy9Tm3jXXrV0Zc3jNIc7v4w134cx9uPXFeqBqnmpMwKMnCTqLpPUXhO8df1Xj+Lb0yAw/WhML11ZdoTieyhAfR+8BvrkHUFn3S5Y+pyU5H/o/JtGIOdr5UEsa55szXA1P+gMTEBgvxEwscYX5N95ZqQQ4n7pJBUx1sx8PP35JPj44hFArwBnV0GsuZ8urSPtNdMZOy3Lo+tZmjx3aMdDhB20OoCAq2BDYFZxyQw61l+rmxYX6RqsFsfc1HVJ8m2NWMZUEIP1oyIO2HfKQVFyi7h8JBFZhmafpopaASvQvBZXeOYQP9hoCIm7tVMf8Vr03YNDfFfSzhe
 QGC9HlOa
 c/s0rZ9imTXF1hCQ2j2cdzA5vShl8s9W6Z5sLj1BIhgA0C1PQjac5M9Vs441s0S6Q1iFNS+1beFG2RHdwBMZab3lTVDsOntTnvTik+KEdf5+5Fcs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 29 Nov 2026 22:54:52 +0100
Thomas Gleixner <tglx@kernel.org> wrote:

> > Fix this by not making a user worker a user of the CIDs. Kernel threads
> > are already left out, as they have no mm.
> >
> > Fixes: af7f588d8f73 ("sched: Introduce per-memory-map concurrency ID")  
> 
> That's not a fix. That's an optimization and has zero impact on
> correctness.

I wonder if we should have a new tag called "Optimizes:" for those cases
where a patch just makes something faster but not "more correct".

I feel a lot of people add "Fixes" whenever they find a better
implementation to do the same thing. This can be misleading, because the
new implementation may actually introduce bugs.

Having a way to differentiate updates that actually fix the behavior from
those that make things faster would be good to know. If you are interested
in a more stable kernel, you just backport the Fixes tags. If you are
interested in a particular part of the kernel working faster (or just want
the fastest kernel where you may sacrifice stability), then you can
backport all the "Optimizes" tags.

Hmm.

-- Steve

