Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A87E0606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 12:23:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mnFHJExS
Received: by kanga.kvack.org (Postfix)
	id 79B2B6B07DA; Thu, 10 Dec 2026 07:23:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 772C46B07E3; Thu, 10 Dec 2026 07:23:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 63AB56B0801; Thu, 10 Dec 2026 07:23:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 397496B07DA
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 07:23:43 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id C7E1C806DC
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:23:42 +0000 (UTC)
X-FDA: 85527989484.20.BB5B99D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf22.hostedemail.com (Postfix) with ESMTP id 161A4C000E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:23:40 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mnFHJExS;
	spf=pass (imf22.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796905421;
	b=mjPauhHlUwfF1n5V3hss3oH+4o2HEMzU1rYXxB/15pEe3s2iJFH/NrDzTK4kedfCj6lJ4P
	5kPwZ8vL4aUYjRuoxPaCQx1/R1rLMqStGOh/13b8wff7G/eYEeI70vL/bvAUOSUQ/8Was8
	mvHTfZR1IrC5AsQAqDQ+HBwwCb+Wnb0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796905421;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7g6W/h+k89qrK8sI05MKGXQgL9UW/1HFKgKhWTfe8QQ=;
	b=1jBGE5r2QYTt1jHQpf/Ys/nke9ffxshZ1e8Q47bW40aRbg3AXgVvZAsQu5AMR6ek7fOM6E
	F8foDxJNhT6C3KKN/hb5WzKN4PTt9RLSXgXYnBQ/MiDfOZ6sWOP+vurwpxfGVI2Ue9n2de
	Nzf4nFHy8DHz8hY/yBexUPB2+0CN8h4=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mnFHJExS;
	spf=pass (imf22.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9BDA86262C;
	Thu, 10 Dec 2026 12:23:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 061961F00A11;
	Thu, 10 Dec 2026 12:23:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796905420;
	bh=7g6W/h+k89qrK8sI05MKGXQgL9UW/1HFKgKhWTfe8QQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=mnFHJExSNrougJBHBkhoFWcyOl6GZK5h/DweprPDbtzkAxAvAQ6gL2qjIRk7i666p
	 aPLOYWmv9Ry+vATkLy/Qky7YV9B24zDgWM6HK/8CHqc/w5IheXYS2HU2FJMHFin4/V
	 +/UBgk8IxFyFXUihqmymZQWwe82Qfuiuzp4hlCwXzk6TdbG/SP8hTKfLvGo1twfQvb
	 wYagqo5t4l7nLopS6uubA2hzhV+BQGBo+BQh2BYMwLo94KGGUCpEdvzsDsLyvW4lAC
	 uf+2PBrqG8AiW4dik+UG4VmgrySyhM/hBmnzgJa4Y9tGldTDCn8oZyUmOJdxJ9Izjp
	 j5XsMuPY5rSDQ==
Message-ID: <5ef17d52-72b3-4f5b-958b-22ddbade88ed@kernel.org>
Date: Thu, 10 Dec 2026 13:23:30 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 0/2] kho: allow disabling at runtime
To: Avi Kivity <avi@scylladb.com>
Cc: linux-mm@kvack.org, kexec@lists.infradead.org,
 Alexander Graf <graf@amazon.com>, Pratyush Yadav <pratyush@kernel.org>,
 Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Pasha Tatashin <tatashin@kernel.org>,
 Oscar Salvador <osalvador@suse.de>, linux-cxl@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261210-kho-runtime-disable-v3-0-8ea70b1b94a6@scylladb.com>
 <157a85c7-0742-4ac8-94aa-4d2ce64f4db1@kernel.org>
 <CAF950WJ0BtwTFJxqKpz04Y+TxNGp8SormHiHzitntjN7TNfP5w@mail.gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <CAF950WJ0BtwTFJxqKpz04Y+TxNGp8SormHiHzitntjN7TNfP5w@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 161A4C000E
X-Rspamd-Server: rspam03
X-Stat-Signature: df68q8abfz7wr5boq5huxgcrk3zanpp4
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1796905420-258113
X-HE-Meta: U2FsdGVkX1+wPNgbOsdO1ifKoUEBOohkhoHTPlJF3AWHAjOToRBrwoP2/+aO+fUibwdoCyuJoMEp13P4j3rhfqoPYX6ZEc3+pu4RGuuczsVLX/82X3iAgU7JlLMwSLg2A1+sxPTAkKpk2yF+OwK+GRR+FptGJiW6lARrn/HDfTDZ18COFbVJfuDeLrvNOth/iKgGmg1dsd24u8hCE9XTla8z3TBeyTxi/Mac8H6utGN8VGJx8bAAfiY43/LLiPB/bQxM8WAEPamvOocNKyXVNMSl6RTRrsxaaeRnxnABLY83Zuh3b5FUUkO7CJ9MkeImORwCzPl+13cSZrW9MaAZsoByKsi8zcMgc71aUGxS5p8G6XBzVQ4rdps5JUXoZQbX/p1AZ+lj6UGzQokBK9z/KdYWNM/DeohSF3d2AdfeNEkNA7x0I3Apv2dDQfIy+B08Ax8FZQVxlt1hP9XTlthOHp8tijsXzVzB7/MJuuGB/tgMWAU1oV0wPPHEL3/dJkodScVu5ANyr7wzmhYUFjkyvuzUvKeFHZ5N0DLrsXkctlPEKxrrrwNtOLh5MJ00a87vzfrCFpTOA3QdnTagE7FCHyENLVnH0XT25VJ1cIr/6cfoSyAOSoQRapt9tIDvdzEAUS2c3nAIohVy7HhAvC8rc3ENS8pm1u8Ghz2C1QQNKQvcJzzEFgyhTUC11FpCyMIj/QBQc5aegKdCx7wC5r/Vx8gLAX2cYqJgYOv8oa/G0qVIjwErruD/NmS2lXR1SctuQ4rFOFcsTAZJ+O6TTHgYkA/tJ133RANSOlCRLFXY249PLhlZOsP521fYIkBOwe3THqizv6Wak7ztQ1DBrEkUVlMAC5QkVsP1yxzVOofkoQQJ4Zk/2+DEGSXz2WrtgVs+SMmkAAZX5wMUHDXeH3FziV8guScN2CVyOJ+sf+655wl6HjxlI08JS9kj2oUmeiTBymhSBubFfiSABI6B7yB
 dEQgnZV4
 3PKGjoAvhq4RCePCFu5VYGFe7fT5a2m+xzUS0PX8JjgEzv4FwvPjBSsqBkqy0tQwdfQ1p2qe8gd0grTEVCbcjyEaV+YlS5UuZzgRuSoP+tQELHDiOOXkMn/u/zKiesFRJIQiBngkzdkUsBRAbD7vrZa2fJSOt4hqBc9EiW4Tfgtj6Zixtfjy/mxBVCs/P0kOPAlxShdPMfFm4JrrTdeQP/KKFrdj296+XQexGbqCMeIsN8PZIKmU3lOvDejcAiCX48AOGIUk7l+1sBljsj/bS77faS8pkkZ7iI2FSMtrFs8TvELvjdlj0fIl6O2lHbvUxJkFW5vGC+iK7m/F04GfKZgE9ZdxpC8ECMnoDHCJmACj8yQ/O087GFdjgShtZQAMumKJJfo0D0QjV0sGidZWrdYAJqs9uw6SdskdJm5ECFn2D5AyZvx72dx1nkDw4svu2Skwd+ydFGv/gXhua87sDYs/Tyfla/UthPzM49dmu2OCGZuobBZCj5FOCTGbsUMxKX08h7nf8jpYw1bB2XLkPpQd1ocSuOaEq1m4plSN5rJHJD+g0E96uD9CC2Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 13:00, Avi Kivity wrote:
> On Thu, Dec 10, 2026 at 1:35 PM David Hildenbrand (Arm)
> <david@kernel.org> wrote:
>>
>> On 12/10/26 11:33, Avi Kivity wrote:
>>> KHO requires a bunch of memory to be migrateable. This conflicts with
>>> applications that preallocate and mlock the majority of system memory;
>>> they may start, but any reserve they leave for the kernel will be
>>> shared with this reserved movable memory, and OOM will not be far away.
>>>
>>> Since distributions are moving to default KHO to enabled, add a way
>>> to back off without resorting to a lengthy system restart.
>>
>> Find a simple way that does not require any core-mm changes.
>>
>> Like using a cmdline parameter. I know it's nasty, but so is having kho as
>> default in distributions.
> 
> A command line parameter exists, I'm trying to avoid the associated reboot.

IMHO, on ordinary distro kernels kho should default to off, not on.

-- 
Cheers,

David

