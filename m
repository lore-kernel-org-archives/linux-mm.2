Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CF14F606A686
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 10:55:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=STmx8gp/
Received: by kanga.kvack.org (Postfix)
	id ABCCA6B05B8; Fri,  4 Dec 2026 05:55:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A94AB6B05C1; Fri,  4 Dec 2026 05:55:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9AA376B05C2; Fri,  4 Dec 2026 05:55:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 7CA716B05B8
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 05:55:29 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 1510512031D
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:55:29 +0000 (UTC)
X-FDA: 85505994378.07.A3C01A4
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf06.hostedemail.com (Postfix) with ESMTP id 50874180005
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:55:27 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="STmx8gp/";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796381727;
	b=NLqWllyqoRAvnNakPzqZnqTmhh0FWxnPBzkjLCVWteX2El1fZ9NbyzTPtu8tKeW0OwjvH0
	AjkausAiYWiOctQWUVFYWqwWSQiV8X3PKqqvUxo7QcwqqALvOcBSGHBBXmT87523JyhKx7
	ldC483wCg5sa1gxryECne6mZ4lLwWuI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796381727;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1h0x+q9WP+nmLXt+uQTCuQyGjNxjb454c2JIM5p/gyw=;
	b=kjpVEAPMfpO0Kwb8rfLeCRTTREePQI3XOQBpa7OT4VSXiIgBfGjpCIkGCv0yG+9ksNL1Qp
	GYLrLmw0ctNKwy5T1QLeqaeRrHPJRW1Td8oURfgW+zBEGjqGG1JoegL46VMpsuPRaWcwRQ
	zBeQKGjElnU/n2+l2ysmLsVNexUICrE=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="STmx8gp/";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CB5ED62E2B;
	Fri,  4 Dec 2026 10:55:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F101F1F000C2;
	Fri,  4 Dec 2026 10:55:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796381726;
	bh=1h0x+q9WP+nmLXt+uQTCuQyGjNxjb454c2JIM5p/gyw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=STmx8gp/qfncp89zULSpVIHD7TSrrVFEiNAUBEObHLJccfmM4RxN1Bj6xikfYrqXY
	 CQCbngWKNodHCcoGHov7iLgIntF3GEmxrfAEtg+p9jN1rPGEAt9VOF7MwJSext5qPH
	 S0FuRNMLKpN1Fv0SwOIxcai7cW+PibHkluGNaEziX2n6ZfprIHJfwvN6absB6v9fuB
	 Ko9Q4eZx/bBN0wx8CgOUrAhMUu8oh/xYUspWZH4b0cA+rJkOrRCIt9XHbel33GcYDD
	 j2cp3xNHfSDDBCFjvSf1v64BPxbttssZ1ytF9X3a/MN/4tlCSBRnjdHW/1Rq2CVrrA
	 f3Pyz4vCqWRSw==
Message-ID: <f5ba9e5e-ab72-4c34-95a8-2ab735a310ae@kernel.org>
Date: Fri, 4 Dec 2026 11:55:19 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] mm/util: don't let get_cmdline() stall on file-backed
 arguments
To: Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 Chris Mason <mason@kernel.org>, Paul Moore <paul@paul-moore.com>,
 Kees Cook <kees@kernel.org>, Willy Tarreau <w@1wt.eu>, audit@vger.kernel.org
References: <cover.1795891579.git.chris@chrisdown.name>
 <3b7ddf9df487575f1fafa7c35d8653ba0181329e.1795891579.git.chris@chrisdown.name>
 <c182f78c-49b7-4526-a3ef-fd56c1b12c0e@kernel.org>
 <axIi4bmIfw6VkxNa@chrisdown.name>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <axIi4bmIfw6VkxNa@chrisdown.name>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: pnp9kmzcw4i4q4p6x8sabjc3tshaepz5
X-Spam-Status: No, score=-7.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 50874180005
X-Rspamd-Server: rspam07
X-HE-Tag: 1796381727-609560
X-HE-Meta: U2FsdGVkX19PU7GJZERx25N9lzec4HGCOvm4JhlFUwYvOv/o2tfNBf0CS25A/UEUe+QLdd8OtV7k2yBltp8U+6BMHL/IpKIeJMNHZISQxU+IiQ1D23pJnC/pyCL+q2KUTgc49kf6H/T4RemIHhjjhYWjdVrh8a4DUgS6HCDSsQkW9QWi02vs8n09wHXM17jil/xfPXbmndnZP+H985NTwoMexkGq1GSIfZ7e70wCx8j+5AskWwuhLwLKo3PPYrdBU/QHXoCHtQpfwBY24qlZqPuc/ZuSR1EgPrFd1PI37eyjbBal3XI67wGFDvvnf/0U9kNcxilIVZoXN3TGWhPo5T9Xs9yOnCkNAZqtIKW7+Op4y/ct09+NbdT2+RliySrd55KPX43hx05j/J6X4l3p3ssiJAqKnbpKT5C2VctN126Wr/qQ66pH9FQkOZhmNvvwPMRZ0MpYxMoDC8QHLhvyLjThW0PpKyxl/ocQHIgKPCHmqedUl9awV7miMMg2yoTUeDLqy5691nkKZMTKBGNSxWn7Dmtltxh7MhIbOEzu7qdIvoEBVZKl17zpAPlXatX4wkW0PEDpyztsi3IWQuSrSJ5FT34TibKrZOqKYl2B0Wqpe+HY8j+bGR6tKxZkZUDfOufugXMFczJVmhRXzvM+gXLKqdGt8VVLAf7r4XRb3btFlPDBfEO6579StbJY8IV8BJgKfHgK4Op481fBzZ+J9qA0vr88TJxg6g9xehMrrLejx6iBnEaXUhfEgHB//iurMV5mrg9hopaCie4WKIU6nid8KfXpkYL7sp2HF92HCwW8a6EnYVdC4WREoP8DB+5IqeRpqWiHph2AwIIOBHq0YcPlU32B7XcY6B9y98sjx1SZIRRpKzfEkMQwtyk8wzTdArWA5nih03C9Jq2A9GhfOv8gTc/UwPZYqE7geUJorH+GjqkRIZZs2X+uTYiwE4BrGSPyHfMDEIHIc7eylZl
 f2o8tYOF
 r5f9zsTg6XuQD7Q+lIm1rbGW1Kilt9j4pSrYiUUV0UQeMLYGYSk7OVlqW9yMIG6CeM5FkA/E37d5v+Lxw15y/lbL3fvVd/eRvEWJOfQaPCmKXsssMoINKL/C7/sj2VYkTqIdFhOY28ONj76fpI90gRYnvs4wCfFu9V2ahOUvdQbuaQMkgIMd5+5t1amWlkqgGx6bJXyUmLe5Mq5Uv8VhTaKNkLXuszdaXbLPtx539ujDmjcJPbN+fxGRD+cijEIEC8QJkDS6/EpInjiJke+eDVjCtjpwRYjbnDmfv2UoNz+7ePZFH5PaRFDq51eE1VQKR3Mp34Yysh2Cq44sVP6UIXbMFsPJssofzVBvAo+bVEUJWT7ZL6KwwJMR4/zYBQWsA8opmoDVy994EzGXivry00XAE8WUcvoLnM73wv78DNPENwwPY5DF3q3QnUiMyUgGXfSnKUhv05JmxV1eWwk2q/sLjwZLvwdnvgS9XyP7ARQk2Vfwio4DwnIV7w1KK0BFeQnn/4M97aaDaj/zkW5GpwRZasA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/4/26 03:18, Chris Down wrote:
> Hi David,
> 
> David Hildenbrand (Arm) writes:
>> Guess which commit description I prefer ;)
> 
> Well, now I'm not actually sure! :-)

Usually the shorter one :P

-- 
Cheers,

David

