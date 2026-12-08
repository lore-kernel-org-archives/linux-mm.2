Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DB9BC606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 09:57:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DoDJZ2hR
Received: by kanga.kvack.org (Postfix)
	id 047BA6B00EF; Tue,  8 Dec 2026 04:57:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F3AC96B05B0; Tue,  8 Dec 2026 04:57:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E50576B05B1; Tue,  8 Dec 2026 04:57:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id C115C6B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 04:57:06 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 4E4A2120BD1
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:57:05 +0000 (UTC)
X-FDA: 85520362410.02.382137E
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf07.hostedemail.com (Postfix) with ESMTP id BBCD440010
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:57:03 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DoDJZ2hR;
	spf=pass (imf07.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796723823;
	b=5Y29raUxgFIzmfP6lkBiZSIb378MzZIE5KDBGpW2yhqbaAAkr4I1TUj6fCG6EBf1zNwBC/
	kExR87lUqgsyA0eLoQpT7wfILadqQUWLgmtpasyMkALNuCiBjIqlu7ecUskEIlaw4RPc/q
	2lpsbdL0Pn1uWS3qwP7WcauSF8po82o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796723823;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=aHD05UNEmy+r0S4xVyYOLaJU5+I/gKxbzN4WX45P4gk=;
	b=YhRFJ7iqLHbQVaBvlORfgpRc+cWt4mZ71z5eEryjlABoYJX9/NJyemewvXRK1Q4yzIqLun
	CTEl9S/fwDdok11k6gcT0+IgemavQ9xYeCls4LGVvB3HqO0CLQ7KEiYBsPuu5KdUiZVJUe
	kSEiYUQ28/mPPbIfCmdar7CMOSl7guI=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DoDJZ2hR;
	spf=pass (imf07.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4B270608F7;
	Tue,  8 Dec 2026 09:57:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C6571F0092B;
	Tue,  8 Dec 2026 09:56:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796723823;
	bh=aHD05UNEmy+r0S4xVyYOLaJU5+I/gKxbzN4WX45P4gk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DoDJZ2hRIh0fOXUdkcp+W+Y/pUCmVmE7d+iU2OC1V0SA+FwMyJM0y3eW1OBrKXdCT
	 pSmLOZzbDZON2Ii1Kf0j80JYJMNFL3j99LgQhgVJwlUZT6VlJuGqexrhwpQoqxj3Wm
	 jkF5YwCvEkeUL0HZPIx2cj/vgnUBkqmDaDONSO+8tBJ4TL1zcYrqUmzxeWwrnCanvn
	 7PyRq7IdDGDnHmTa17FhJiPQTg5U6qp1pKkGZN16S2ZU6cQLuS8zOj4pQfuJs5MUn7
	 9pNEnmdTOLSOvqLQLa9A9EI3qJFgkrktqfaDqDiDYoI0q6YuQB1spwVRlcDHyXeQwT
	 GZh8sKvgSbcBw==
Date: Tue, 8 Dec 2026 09:56:53 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "JP Kobryn (CrowdStrike)" <jp.kobryn@linux.dev>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, 
	oleg@redhat.com, peterz@infradead.org, mhiramat@kernel.org, jolsa@kernel.org, 
	akpm@linux-foundation.org, liam@infradead.org, surenb@google.com, david@kernel.org, 
	vbabka@kernel.org, jannh@google.com, hughd@google.com, kees@kernel.org, 
	mingo@redhat.com, tglx@kernel.org, x86@kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-mm@kvack.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Martin Kelly <martin.kelly@crowdstrike.com>, 
	Andrey Grodzovsky <andrey.grodzovsky@crowdstrike.com>
Subject: Re: [PATCH bpf-next 0/9] uprobes: Don't stall fork() when mmap_lock
 is busy
Message-ID: <axfUOhvGOyDMDWlW@gremlin>
References: <20261022015712.1297331-1-alexei.starovoitov@gmail.com>
 <2c336bb5-b497-4b1c-8ed3-1e1847fd5fc6@linux.dev>
 <DNF2HH0FVIQL.1IAYICOMTTJ5R@gmail.com>
 <71356bbd-62fa-4bb5-a8ae-9f311f92317b@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <71356bbd-62fa-4bb5-a8ae-9f311f92317b@linux.dev>
X-Rspam-User:
X-Rspamd-Queue-Id: BBCD440010
X-Rspamd-Server: rspam03
X-Stat-Signature: fnzgfzjn4ziqchztouednw5y1utgsnk3
X-Spam-Status: No, score=-6.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796723823-270000
X-HE-Meta: U2FsdGVkX1+u+cRgnXNmDqxsU2VEgHimSbm6kYZ6fyKNHV8KGJjU71oyVlflx0LXOZO2g9jRSQWphelsUxxdyl++XWlrvWjWWT46zQd2ao0bXMM9XoWvtpv0oyr4XHOIOnAImxM/a0RD0tWrp5KtlYvd77PCi4/5EcBkxD4okMIRaCwuOz6ZIQ+9sj2RfS4zKwf5c/eqFDw3wLQPl+obEEbDppZpc0OaUIPM+bUjlGxrkofbR5wkUpGOrYyOwfdUvaY03/MCvLf5fZLALFbnGw6z6PdWRtTcF6UlZT1jq/sYycvvRrAcxbHN6azqpUP3LJAw2cOcn5HMMloDzYCNBBH2J26vFz4mWI8jaJ3elxyZsiWr0hBGgYO3WaTo/YgltdPj7v6wkOJHzd//r0Lr73Yw+oR7OoCr7hhsqp51DueQayVg+UVZLYg3bGE4Ei6HCMKYaeOieCED15IJzq/qIjK6z5S4JbMAjK8r8oDp0WuX//IZ73pjMMgUtyxMUVXUbZa2im+lyxns1KaxHefcYk7FJALYvmjFHOFs0OEA2pAu8Y1kZ/wLVFFos4oEfsFGz0zHDp6iiYchWW1odMKqZGJy2e2NT4JMInA/UCHWuUqIirCKcvGa16AmU0JT97oEYNytM2CdBPoQ/MY1/BdSHMj67/JfuF8MCFrlmJZGGHk/3FD9KwGwiAW9/RA0JqXygN7W0whiNrouLkpQiFocwbPxKDIfkC5bAKF4Kwb41TMuxqJv0GoLyFqeuywpUVwaj3vR7KOl4xAiq12xATJMtDjiBQTJ30e5QIyBzpCjRV061YqQ2d6NVbM8Rhr2Oq8qcx/irhxmCMdXBtJn0chl+R/DE4xfZE5vDe7m3aXygLNrV9Jpi3wWpiHpYal7kpjTrcgYKForO21kbt/lHpH8Rcd0+8S9V/YQWq0FDzaoeCDu1ikKdem8AeuI4bR7yarSJ4antYw+aGiD6QDGZOH
 5wVZ/lAa
 9MA+qp93PU1H3NbYmqnr7USxXkbhMzPuvVx3iaE6nirvXCjLq9t5A4Ce2R0SOGlceltzbbMTpyE9HndJf/f+qh5dv8cbNF1fXJnB58vLEpkWl+2BX18y5wes7jlZrTLOd3WYUPKXDxmMd8kGipQL4hpA56Ab6ClVe6/bvonoCl47y/NAHxwMIRC6oDgMQAHHr/h/4JtYT4k9LLIU76v9KzSL3ImfPdhISUvotu2PM8IH7k0o3njTIryp6RbvEbPhAacXI3A0y3nT7TdfsTYMzNDuDsuq8Kbqc5xYdSG1LaG5vKHzP7dKQ5F/JgyeP75qKCCDu8iAr61XO1kzS1ma6mXRpebo05D7vSaGC0zVyXHrZWburPJR0zuOlOAzdia7xQSdkN5We6dde3ID9ucZYPWNjX84qdmV3SXrwnemWtrLYeOs58oPkbQK5NYwosoVLjNOqTK2pAQpCd53S9jnkf/3jv8PJ5Y+kzmS8aDdrLsNZjiLOkokquY9YArTPgmehKyELJnT/rLj4FXnn9eFiU0dWPCN6zWTI3aTPzGZIS2Soz3zZMqWbcJ2B9s/gR/AJ++aicZ5Rp2W/FIdCHBfCs4bf6hPx5rDMeFYB
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 10:34:31PM -0800, JP Kobryn (CrowdStrike) wrote:
> Sounds good. I'll pick this up.

Please make sure to address the unaddressed feedback from mm people when you do
though, thanks.

In general the mm bits don't look to be the right approach for this problem.

--
Cheers, Lorenzo

