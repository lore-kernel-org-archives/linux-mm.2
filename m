Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5A325606A32D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 12:09:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fLqWNZEY
Received: by kanga.kvack.org (Postfix)
	id 7C91B6B07E1; Thu, 10 Dec 2026 07:09:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 779D86B07E3; Thu, 10 Dec 2026 07:09:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6431F6B07E4; Thu, 10 Dec 2026 07:09:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 43E216B07E1
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 07:09:26 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id BBE96C0717
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:09:25 +0000 (UTC)
X-FDA: 85527953490.25.FC9A413
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf22.hostedemail.com (Postfix) with ESMTP id F3B6FC0011
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:09:23 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fLqWNZEY;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796904564;
	b=5saGdi0wTY1l1ObV7VRQ6JfTA5TX0YRWB0I4eZcFsZIljORMfMuwhgBvZBnWCG1e1KXgBz
	mZf3QbmtFa6cP+BcEP+hMMoTb4SEkXNujAJOvXXig67bTrE5+VPVoDEB9YB5HBtfxWFOgA
	e6ZO26dVUk0kUtilLjcRB+WF4jK1JGY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796904564;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CHJPkaOUqd6MKxC0xLmHyHvV3adk3ALohIrt1Yioyrk=;
	b=2gih5ne4TMjW1dWXQHiym3XTH6JJnmeDtkaAZP/ePyeem/VRd9wwz5HJdxc0BqmexQVYaF
	v5bBkObyS/nZKD6NtITwvA2HwA4BgagID7FRBHhJi9M0Y755lEpIkW8r70Kw+G9arAPOAS
	QsSCNhqsCYfcRw3gIksvtqrBEo5eawc=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fLqWNZEY;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6C4DA60F48;
	Thu, 10 Dec 2026 12:09:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5E491F0092B;
	Thu, 10 Dec 2026 12:09:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796904563;
	bh=CHJPkaOUqd6MKxC0xLmHyHvV3adk3ALohIrt1Yioyrk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=fLqWNZEY2kXctPwxtowWR0ow5lqlICXTQAazEoPCeyr/1n7P3OTaFem4PNRvAq5um
	 O/H994sJmdCjmlIogs6ReKtejG5zjRtjw3NZRbLefltbBcT1OYV+PqUMngfqOw9Ulm
	 Q6NF36eLAe1jbgwN4yfGVfUtVOl0dpGA+7IQKaAE8BWtBv4oBNXdCO5VNk8efi3Ovw
	 tTJj6StvXDC8wTE0PQNTM1Lg7dLchNOJsaRN7Mdg86yx1KPaEjrMGV/JIYXic68PNx
	 3aWR3jFxOQQSFPb/QwpkbxyDpcyliGtvRwUwHRAM9b32dGGWT+QmySwaBr5LOraCaQ
	 blJAMb1f0eWtg==
Message-ID: <c37788b4-952b-4fef-a196-3ede47e4fb4c@kernel.org>
Date: Thu, 10 Dec 2026 13:08:59 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v12 00/30] runfd: Staged PID 1 execution
To: Jarkko Sakkinen <jarkko@kernel.org>, fsdevel@vger.kernel.org
Cc: bpf@vger.kernel.org, containers@lists.linux.dev,
 linux-api@vger.kernel.org, linux-arch@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-kselftest@vger.kernel.org, linux-mm@kvack.org,
 linux-security-module@vger.kernel.org, Aleksa Sarai <aleksa@amutable.com>,
 Alexander Mikhalitsyn <alex@amutable.com>,
 Alexander Viro <viro@zeniv.linux.org.uk>, Alexei Starovoitov
 <ast@kernel.org>, Andrew Morton <akpm@linux-foundation.org>,
 Andrii Nakryiko <andrii@kernel.org>, Andy Lutomirski <luto@amacapital.net>,
 Arnd Bergmann <arnd@arndb.de>, Baolin Wang <baolin.wang@linux.alibaba.com>,
 Ben Segall <bsegall@google.com>, Christian Brauner <brauner@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, David Howells <dhowells@redhat.com>,
 David Woodhouse <dwmw2@infradead.org>, Davidlohr Bueso <dave@stgolabs.net>,
 Dietmar Eggemann <dietmar.eggemann@arm.com>,
 Eduard Zingerman <eddyz87@gmail.com>, Emil Tsalapatis
 <emil@etsalapatis.com>, Eric Biggers <ebiggers@kernel.org>,
 Georgia Garcia <georgia.garcia@canonical.com>,
 Giuseppe Scrivano <giuseppe@scrivano.org>, =?UTF-8?Q?G=C3=BCnther_Noack?=
 <gnoack@google.com>, Hugh Dickins <hughd@google.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>, Ingo Molnar <mingo@redhat.com>,
 James Morris <jmorris@namei.org>, Jan Kara <jack@suse.cz>,
 Jason Gunthorpe <jgg@nvidia.com>, Jeff Layton <jlayton@kernel.org>,
 Jiri Olsa <jolsa@kernel.org>, John Johansen <john.johansen@canonical.com>,
 Jonathan Corbet <corbet@lwn.net>, Josef Bacik <josef@toxicpanda.com>,
 Juri Lelli <juri.lelli@redhat.com>, Kees Cook <kees@kernel.org>,
 K Prateek Nayak <kprateek.nayak@amd.com>, KP Singh <kpsingh@kernel.org>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 Lennart Poettering <lennart@poettering.net>,
 "Liam R. Howlett" <liam@infradead.org>,
 Manfred Spraul <manfred@colorfullife.com>,
 Martin KaFai Lau <martin.lau@linux.dev>, Matt Bobrowski
 <matt@bobrowski.net>, Mel Gorman <mgorman@suse.de>,
 Michal Hocko <mhocko@suse.com>, =?UTF-8?Q?Micka=C3=ABl_Sala=C3=BCn?=
 <mic@digikod.net>, Mike Rapoport <rppt@kernel.org>,
 Neal Gompa <neal@gompa.dev>, Oleg Nesterov <oleg@redhat.com>,
 Paul Moore <paul@paul-moore.com>,
 Pavel Tikhomirov <ptikhomirov@virtuozzo.com>,
 Peter Zijlstra <peterz@infradead.org>, Randy Dunlap <rdunlap@infradead.org>,
 "Serge E. Hallyn" <serge@hallyn.com>, Serge Hallyn <sergeh@kernel.org>,
 Shuah Khan <skhan@linuxfoundation.org>, Song Liu <song@kernel.org>,
 Stephen Smalley <stephen.smalley.work@gmail.com>,
 Steven Rostedt <rostedt@goodmis.org>,
 Valentin Schneider <vschneid@redhat.com>,
 Vincent Guittot <vincent.guittot@linaro.org>,
 Yonghong Song <yonghong.song@linux.dev>,
 Zygmunt Krynicki <zygmunt.krynicki@canonical.com>
References: <20261208144501.1176622-1-jarkko@kernel.org>
 <axirN3FwHMSZ1AYN@kernel.org> <axit_jH7TaDSkzkE@kernel.org>
 <axiyJGxQSObSNuj7@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <axiyJGxQSObSNuj7@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: F3B6FC0011
X-Stat-Signature: 7b61q9fas7dwstr59ym5zifwwqefy6dx
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796904563-613212
X-HE-Meta: U2FsdGVkX1+JvyCBEA/KHuolrbLVxpEE0gak/o0iSuoy221JGxyGpu7MDFtGaK+/xI1OQSzPXD9ZwxB+9Xr9U1JNGK/hXzDc1weGDOWPKZrj9oFIublpJn8yPshAG+Y0qI/WgqZTVt5OZsGR1SAovchLWoWEPp3PlkUrf5o5XpNoHVOhRT/qQMhaixsUV8ZdvNZsj+bVOVnDT7klqYQDKxq7SHABcqTN1ZsUyMe2PgQ2/1KNYZsGDPUZLnLu4vqiWZdZaz/5nVxzWX3W1n/uoi/gCGU682yNj0oZAZjhhF7CpnuMRJBOYaJ5XAJuB1zc+eT08yQg0E8i+mkpMUfCNgD95sSQw34kFzM85Q0IBnT6e6fFHN+67Kq3rGh0HqozfEN4yzfBs1MuhcALUqmHywP7YRxRM4NYIIm5LloLZ5AY2E1dMCsVd3L0kxNnudybWkBQ+x0LqgfujisS9u5ToPyiBiScb1SgfJUfJZrobtVvTFsLsUmEzhGujy/ob6fC0j7BDg/nLuOcTKB+7xnNMMUy5I9IH9ZJEjjRVOtSnZtg8FkMFJnZhRXy4rhAiE0zND7pr5KlKRZHXt18Yb9CXEnHu+T23Z0H8RV+9CfmhYwrYr4N4jlAoNntEHDy0vXVTbQTjqWWrw1dmIbfHpzOwGGBQG3s/ZEk/qajbhyy04e4ivbJDj+EuX4j39iT5j3eLTbAb2CE8F5ezXBV16xyy+ksHQ2mZqh/W3+pXt2gR7ugMQGSO2a1nPq9HFKpZ0P5CDPmFw/K95QkbZqM/6vFKjG7SQl+pe2ipYo6lo8niRAKzCUUWMeaC/iG0XpWrNADrAjL7a1kPX2uWh3RNAuL9II8vLOjwnroDqcn9EQ90Zs+eOecvRPBfJEsmkADGYdSQPVnSTLQM/CfNUJMNxChB1EXz4U2CT0/OLNDXQoHaJkFzSuZCpkXVX70mQAwBkuBtwXno8DH+AG9oD51fVv
 P7C1fSdD
 inF1yv0o5FEtiJZpyEs65MwM4t4Lq1eMfEsydRGM+V9I1KgqUMclg+Eh5+TO23v8id1LoafgIO2Hf5eKthivIwuc8XIEhBla2+0g8BOABNHqDs5WqCm12PBPc9/ONut5EhjXept06HW0pPx+HleQivh0NL06amTaq9U9/pn4fGaDxlMuxmzdrsuX2WVbf15P4wMm/wusTcgIQhzulsJe7rMKaLueeVj02ANXiV58PoFILL5L9GWqGNCkYKzmlB0Y5IAtM1bC+YsIiHeedRXp3+SoeRdsHQEAlWmWwz8bCqPUet8UlqE/byZgEwKyTG9z1S6LAOAe5fOuJ1DFPxp3RqrNgG1wqPgOjl6kV3eIgtu1W2A3HkOI19qjvJthAu4qUG+mTpmHdCWcocB2krVvhJvNNJbNf2PftKaEkBmlecEuXwFXusCMarohQEmbdT+/4bktutGDYPJ3rdc0CyrrNOnKlYqwQtKDwEWIec/ySmn1DW+/S51lzkUBw45RsMILlQ1wHbMAOp/RF613erG84qjv7AQTUo67GJ3VT5a571cr8sal3UQg6M18ERQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/9/26 02:43, Jarkko Sakkinen wrote:
> On Wed, Dec 09, 2026 at 03:25:22AM +0200, Jarkko Sakkinen wrote:
>> On Wed, Dec 09, 2026 at 03:13:31AM +0200, Jarkko Sakkinen wrote:
>>>
>>> I can promise to provide 8 month window for as critical issues as this.
>>> This was the max wait-window.
>>>
>>> To have longer windows I would have to stop thinking or reading about
>>> anything. For me this was more like a frustrating itch than anything
>>> else.
>>>
>>> I would assume that it is very common sense to think kernel having two
>>> tracks for process containment:
>>>
>>> 1. A faster track to provide tools that are considered but do not
>>>    require anything massive for kernel that it already dos not have.
>>> 2. A slower track focused on making the management of containers better
>>>    and more secure. The faster track should aim not to cause any
>>>    bottelenecks over here.
>>>
>>> Just with vim, patching Chromium sandbox took me 15 minutes, and last
>>> time I've looked Chromium's source code was 2011. Trace derived
>>> sequence diagrams for anything I put this on hard to not get in
>>> balance. They look boringly same.
>>>
>>> This tells me that give it to bot and they can mass patch like hell.
>>
>> Try it with an agent harness. If you do use my tree over patch set for
>> up to date version, which is just bug fixes because uAPI is good.
> 
> Cells is neither enforced to use this. My Cells example was to
> only so what is imaginable rather than what I think it should
> be.
> 
> There are two possible futures here:
> 
> A. Cells would use runs.
> B. Calls would not use runs.
> 
> In the future B, it would be quite likely that Cells ought to be
> for more data center centric use cases and fbrun() at the other
> end. Nothing wrong in that.
> 
> Cells is not designed for what fbrun() is good at, and that goes
> in the both ways.

I suggest to stop talking to yourself on the mailing list.

It annoys people.

To the point that I will put you on my spamlist if this continues.

-- 
Cheers,

David

