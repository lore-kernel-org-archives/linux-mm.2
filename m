Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B104F606A333
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 06:18:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j1MxWRyl
Received: by kanga.kvack.org (Postfix)
	id C8D7A6B05BC; Wed, 23 Dec 2026 01:18:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C3DDC6B05BD; Wed, 23 Dec 2026 01:18:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B2DC36B05BE; Wed, 23 Dec 2026 01:18:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 896ED6B05BC
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 01:18:29 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id E9567A05C8
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 06:18:28 +0000 (UTC)
X-FDA: 85574243496.03.3E4DB41
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id 09A1720011
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 06:18:26 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=j1MxWRyl;
	spf=pass (imf31.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798006707;
	b=M42gERmHb4ugHwNtk27+sLlZDiQQE/yBYeG5Lat7OySiL/bTg049QMGX7BQXT833CKClyK
	qloyU4jLRiDCrI7I9g/+Ila+tC1EUo2cvvp6tHmAqnHwvRVnZo2ZEUDrh81JDOXG4pkaX+
	w1UG0VvnjOoPacNbASu0DfekhnJt10c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798006707;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=C4sGXxye8LaSqLp2yzsXCNU2ZAweHV/JLEEpFdyjrEk=;
	b=3PqiQej9wXLvG4/Pxh7ZcxcR9/0JZ4/qoyrrKRy8DMbIkKbybTDe/wIkf/PGjYUi7gXf8W
	tTPrB/NSpAb8oCHagzYtvo3o3OjiRSnLUjCNkHzSAfG26x64xpeCPzW0qaf7qGg8qecrtW
	7Ln+F6KqHgIJ4/c/rwWolgtpoegK/0c=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=j1MxWRyl;
	spf=pass (imf31.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EE08640799;
	Wed, 23 Dec 2026 06:18:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E89741F000D9;
	Wed, 23 Dec 2026 06:18:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798006705;
	bh=C4sGXxye8LaSqLp2yzsXCNU2ZAweHV/JLEEpFdyjrEk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=j1MxWRylZtqQR+6T9/yxmV85bwhtf/CJYUChdPGwgQdcQXkq4gO9awP/bHnzlVnWD
	 m6/Fpu3qWLbpJOX9buVcq3CGt9zsG9mChIeVNGoG3BdAmN3spVZ7+ycS7GTuKhXteX
	 7mPGtnom9oy4PEhUlAbFENPlWSsBNLX5QlPATjkNYcHIVu2mqmVFJyD0YJchsz0vGV
	 4Qklx6ZH1n/YwY4IGKS2CmIOI6yK2MEW15t9YBqtm4iV0/Bulip0RkZ0z7mDeNhxU9
	 9hmWjsVrOeerKDLnGl6ieaUW6JFrlIf7YqLHK3IwTcqMg3Ia51/N1Lj/BG5qmGMRyD
	 H5chHvw14y6Rw==
Message-ID: <eb774f10-e148-4102-9d2a-466c2a04a79f@kernel.org>
Date: Wed, 23 Dec 2026 07:18:19 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] selftests/mm: cow: check malloc() return values and fix
 memory leaks
To: SJ Park <sj@kernel.org>, Lorenz Barta <lorenz.b.barta@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Shuah Khan <shuah@kernel.org>,
 "Liam R . Howlett" <liam@infradead.org>, Vlastimil Babka
 <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org,
 linux-kselftest@vger.kernel.org
References: <20261223020430.95602-1-sj@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261223020430.95602-1-sj@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 09A1720011
X-Stat-Signature: 5u6hd3dyy73zh88znj6jdy1qwggtmas1
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1798006706-842240
X-HE-Meta: U2FsdGVkX1+cvo2l75AhzBFr03vxK58E9+AB5polwaZODVBtSUhf5GMDrZdMCkFlh4+f1YR2jXiQPqjsC9WcPGNdwb7obgzruYMj6hThRMmnTLpcMM94rbYFkKYFTMyRWfkhCK9CjwAqdQc5VRAFK5iegLGD+8KuIySaztVNACNzumaBtx9zhmNI2dNhk4zCFAHb9BINiAIQnxd5HbxH3LOW25ob2lcG8Q+6QCzvYrnk/mltwDyIlgfMR1ZO2EB0rg7r8kpgJoekLY5cjt5gpkXxAXDZXuOqYKvnZTR43Ln2Pbb1KDU8FBz3Q0YW8BFxzkHHtwosdCs0bjdj3VJoYMut7ugUTV9t9lo7g6DqiC4cpUv7dQ4i77NjBtTkOPxq3ThWkL1MZnhfJhCvePlWo2csW7qexsPe1+NVn89AjZZ9wO9Xwpps5ZgbmTgstYWl6Vs/0Ijte+VCDaQSfgjM2W3FOM3QxshXFCVK3OPUWnADvCWGck5DH4kAqOLBeBS0g19o0WRF5ndpUZP3pVYRIUA2W768WKoBCC1x+T/U56fDemUv0AfV3FOoUB+c0PWQq4JJxrmRKLtfckauonWnGrP98stQyHgYf70qnugpV+KNwxOErWIOdVOuhahLVd2r4Vb48yWqonDzZ6qzyuLFUdH5pe01cIZZRKZbZcLmdFoCTpLNPd/HKOyqrsOXmO/btSP6E2DjNpjhdZ1yoZTg+NHBiCyp21zQtif+RqGv0g/payqFDK+nEMiY/dZF990Y4cG2qLqJ05sSisj6Eyn0yBZyr5k/yehPK5dlOpkqgIaHhsBKBUMupwjJ4h6VBy9+QJloSS7kjDkVn14x4o1o94+yt1B6ymBfM9ztfxutWcs7fHtT1p68IzDtf2Lqh6BpcvHi9fMYF4km8cncRpguC5hddk6xj0XjwC8CiwHYEzSU49lS+kh4/fQi6l2Z8nn447/qvB2XSAm/UC3cfRj
 VnFSCtwt
 UcHeKJOaI1zfhhGN8yeCG9BRwWGeFGj4rjTn7CdsBg2wIwMJ4KtnjBeGAF6MAAt4N/oO7Q0FQHMyPElTZYMeNRDPqyVVCrH516k81YnGnaa0ek5m7l6CTNmH7MpWT6wsRIWOLJwYbRem0jECZNfarNRYg3ubEoIBXloe5IN0xQ3ethIW7dDXNzOcXMYdy6ofLAMFOs0IcN7G8LL8oov7+eg7uaz/RkDriOtg+bjh7ReNQ8NnD4jH75evQLvjs+5qTCYoIQiaamPaK1iY2vgUn8gOcH+NbBxywRbVxeNuQaUVdquwU1r6ixMCI8+O1ZKwsDG9S7czob5f1pAUN/arruO6oZCooqtTJ/mTNQ+27euZjMdXe069CkZQgu/qPjtUL5sXwsUJ8Y/jLpqQkpIV3fENEXj8X5w7hOeGeVTLyn9YbpuAshEOnZDj7I+HywFRYmxP+0j0c3QzLPQh5SJ7Deh7Hzhz02rk/ma0eipDAsDlnRRPcGHlKjKh6jdrFHeZYlAAVavLSxah8gdEdYgftrfseFQ/o1vnOyFOWsyVE88OFjuF/nm7BYDL3phoFzTW5afq66CeV5wc/eWSlwWrryrfLOxAWUR+b3KaH
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/23/26 03:04, SJ Park wrote:
> On Tue, 22 Dec 2026 17:30:41 +0100 Lorenz Barta <lorenz.b.barta@gmail.com> wrote:
> 
>> Check for NULL return values from malloc() in child_memcmp_fn(),
>>
>> child_vmsplice_memcmp_fn(), do_test_vmsplice_in_parent(), and
>>
>> test_cow(), and free allocated buffers on all exit paths.
>>
>> Signed-off-by: Lorenz Barta <lorenz.b.barta@gmail.com>
>> ---
>>  tools/testing/selftests/mm/cow.c | 64 ++++++++++++++++++++++++++------
>>  1 file changed, 52 insertions(+), 12 deletions(-)
>>
>> diff --git a/tools/testing/selftests/mm/cow.c b/tools/testing/selftests/mm/cow.c
>> index 3264a82857..2c0df7f625 100644
>> --- a/tools/testing/selftests/mm/cow.c
>> +++ b/tools/testing/selftests/mm/cow.c
> [...]
>>  
>> +
>>  typedef int (*child_fn)(char *mem, size_t size, struct comm_pipes *comm_pipes);
> 
> Seems the above new empty line is unnecessary.
> 
> Other than this, looks correct to me.
> 
> Reviewed-by: SJ Park <sj@kernel.org>

Yet it will be ignored during the holiday season:

https://lore.kernel.org/r/78c81b25-b867-4825-babe-329090390415@kernel.org

And so should you, because we don't want to encourage flooding us now with
non-urgent stuff (and this one here has priority < 0 ) :)

-- 
Cheers,

David

