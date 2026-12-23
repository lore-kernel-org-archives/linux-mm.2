Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 336DE606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 00:43:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s+4hNGZQ
Received: by kanga.kvack.org (Postfix)
	id E33E06B00EF; Tue, 22 Dec 2026 19:43:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D96246B05B0; Tue, 22 Dec 2026 19:43:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C5E076B05B2; Tue, 22 Dec 2026 19:43:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 983B56B00EF
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 19:43:33 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 18B211C4DBE
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 00:43:33 +0000 (UTC)
X-FDA: 85573399506.23.323D317
Received: from mail-yx2-f7.google.com (mail-yx2-f7.google.com [74.125.224.135])
	by imf15.hostedemail.com (Postfix) with ESMTP id 51E7BA0003
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 00:43:31 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=s+4hNGZQ;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf15.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.135 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797986611;
	b=nTS1a1UmiS75mYCjt/iDNRE8Wpr8xAAIV5roAzUEor0I11A+miBdVZ6ryWJGl1Wc7xoeAv
	uChsGpeT2+OXiG5fLyXrSpyWsf+TutZtqRT79G4vaDaQbMJNzDJ4GIOw0Mv4fATDw+WL+C
	XNa8z4jB2fHltahrhtxXozaricxJ5LU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797986611;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pNg89XmxpsOp5xzhMyCkZmG460WPA+InyGg4qGgJSsI=;
	b=NAZFZuPaKP6eAAPcOSxbl9LKuuqgud2AzDfIOLrunGaWPD8Cn4aHShy5hshfc830gjKlIF
	HpjfJ/qJL21X5kn3dgOZtdHAQzAw+abVcMa/dmnGmLYRJ97c9TI52lSY3Yh5h4gaHHLteA
	dEra9n92UqDHhSCl2AlZON+zDq1ydYA=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=s+4hNGZQ;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf15.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.135 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com
Received: by mail-yx2-f7.google.com with SMTP id 00721157ae682-8b9174fc152so1424887b3.1
        for <linux-mm@kvack.org>; Tue, 22 Dec 2026 16:43:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797986610; x=1798591410; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pNg89XmxpsOp5xzhMyCkZmG460WPA+InyGg4qGgJSsI=;
        b=s+4hNGZQXCb9thTp6iG0BlmNxaxTssT+UUbQ6G9A0N4WYl/qN7/B8gV9Lg3Gw/E0y3
         10hU93V32lg+C96u4ME7qBhT8xLT2gWSwnwY2lWDFSrt5V9imtFb8Dbk1/ZT0hczy+hS
         qx1NvX/8IeU7cgM6LuVUqyK2/nDr1nCkwK8gYAOZOotomlGAT2fuBpfpHokmFN0yDOjU
         lnULWobOXjI+Su30ekeidEe0qPLumZ+GFn5EqwZSSvTWL5684SraRDO47E5W9q1dSh/X
         yJwrlkSV/mj6W4Zweb+kdQZ1SUDmaS5gvSJAR8uY7nuBeatPp58UpFVXkJIFa2WUWQuO
         8btA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797986610; x=1798591410;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pNg89XmxpsOp5xzhMyCkZmG460WPA+InyGg4qGgJSsI=;
        b=kY7PQkZB2Pc/TE63Sfu5rVa2sEFkXt8DlLgHo7e6z8vNRZmoAiwoB7yMz2oNycQbIJ
         YLA31jkmkQUvxVd5vROw+Fkc1VRLN2ftaaY2yHBi0MJpOdYQaHyVKEBwcs7zA/5Tcz1t
         504W6EE99X2zgde4HRtQ55niqL50AhEYB2ygT37Lc6CgaHGQV1BAlAdaaEINCw2y3pAK
         97qCoVgk0BZLKo4z+E7k/8wI+GYnB5Xy64x1rjBtF/rV4ZJfzoDTrFeEDbEfkTFP+p68
         RFq8Ln7/NgXpKGIoErfn4K87i+7liEAm3TlUIUVj4PYpMdQb3HqgIrLVaXoJGEgDvGL6
         B/KQ==
X-Forwarded-Encrypted: i=1; AL+hErGl2ZfPydJnzKoIniat2wBXty634DR0/GJVzGANnmdcnPF4BED9GHEuEuFXXtnNowu7oVhirkiuEQ==@kvack.org
X-Gm-Message-State: AB4q+uHZEb+il97eKSXuExwshBR9OAroCJ9iZezoqZJn6s2647FbEGj3
	oIXWf9QdLf8t8sHCqTPYy6cbRFzXh37JMiwWXCKkOquCxpBcRmaoaz4=
X-Gm-Gg: AZFdTZeOO6OPO0VT14cfZ4nlRidsecx1PuniBZ1ZnkWrrgwLU+K5fa92E1ZIHMIMOjE
	BZrSAxi4FwjokUeIQrdvLmKJvj+4eEwL3iLriR9H5oVUPgz1M5VdCmhqTmhaC7iICTRlZ4k+4tk
	1nGDz4IKVdE4jb59P9bej9P2/qpcKASRcs4SCtCMVaptIRYupEG65uDels1/YaXNX5QP1ZdOrWb
	sASk1ulL+qrcFPdfXIHb+r2StLaEPTnmVkxUdywp6uUVznnhHPzLtkpUHC5nHeHGx8pzm10o3hh
	AhmzS4pVp999XO1m2j/bicqgpYUnwJkH6KHABF570I6BvrD5+DMyUnlAM6K8l6s+IosMP1rLG+0
	QvZpemG30mZHrfu1qUNlBVnSdy3hYkb2IfboGwAggx11HZQ7/Y9TDJGznqKG8gq6SvlNoGsGvx3
	qBSJbmZMQZCQsZw5yFcINGs4A+nzpwehXL9iis1fUt6rigN+gUSCNi2YBketzZiSVjk4ISw6hlj
	yWv4mn16plXaJvp13EYRbX+9pdDprkRNJq71OpVMVQSl+s9toTcXPtCfGB6NpmuKzbrQsqsjbVT
	p1I6NqS1+54R8xnnBzO7PLZF0BBWJyydldz/Y1VTwqH0idRZBzTOIsZzh8pUlxAOCOOK4/gAaAj
	nL9bXBHtAlfvr4e7iakY9nhRKsutL+fumeWWZDgY=
X-Received: by 2002:a05:690c:ec5:b0:8b4:dba5:f100 with SMTP id 00721157ae682-8b9192c0506mr12083217b3.10.1797986610440;
        Tue, 22 Dec 2026 16:43:30 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:f035:d760:a593:1c71])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b900c2d880sm34816887b3.11.2026.12.22.16.43.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 16:43:29 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: SJ Park <sj@kernel.org>
Cc: Ravi Jonnalagadda <ravis.opensrc@gmail.com>,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	rostedt@goodmis.org,
	linux-trace-kernel@vger.kernel.org,
	kunwu.chan@gmail.com
Subject: Re: [PATCH v3] mm/damon/core: add damos_quota_goal tracepoint
Date: Tue, 22 Dec 2026 16:43:27 -0800
Message-ID: <20261223004327.99638-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261220214424.111042-1-sj@kernel.org>
References: <20261220193709.65224-1-ravis.opensrc@gmail.com> <20261220214424.111042-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: mddnaei1u3jnnqgkaczmkmztdioop44b
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 51E7BA0003
X-Rspamd-Server: rspam07
X-HE-Tag: 1797986611-187978
X-HE-Meta: U2FsdGVkX18APhOBbgKCtcq9m2El0Evf1Dcc6OyJOv8eT3n8PMY4atyFGIMfs2yFme4tVQZhbceP8ezyrBYzNG8aQkQQyR2Q/OuQcxk2fU9ZEipgOEo+VfAQ/KZMKhebGo4GjQVt/4W6NvfEBJLwvH0K1BNMTRPvko1VYJtPZlMy3C4ygyptIqLCI1sptMmMzAmKHGFa9FUaQrf3973pa9rZcchDVhB6cRcEeNVS8v7EBHAeZ/MEozY8Q+O/uRIxo1AVv+aKG4xhyR8TZqJgOan8B7y+f3TmGSuT5jnZt2wNgYzwnFicNwfGg+ayC3vepnb9qW8MegUCNuVDzEt11STY/R4ljyDXGjkEcRUn+DM4OfQzDfJyMW6v/YuB35Nb2t8fKx47WrvkHzr89HtlLy2TMVQ0bRJmQTWBhEYNwMYhi+D+dWOpk3vh2Wpki2PZ9Ehb+SJmjtBHzA9ZkA7xG2cSkFfMUj8je3aQS9tCIZWvIb0geHhE+q1dMBQjvxvxYQR6ab/7i/xAdKnPMFjsDjkEK3jEqKHSaFloyYzthBwL9ciRqP+exozYDuNSEvEIdENJRuqH5sgz4r+mn7aPOwPyTw7t+0F44JR7zS+PQITscRnma6WjmFi2lX7PsFzQpWry4DapJIzyTTVI91Q9skpmxR8cPxb/ChybM/dCMhIsKhhCpIN6u49XGgLNKMM9xvKWnAY3YAAO2xYnrwDQYZzS8dkHcInWUTudkBq7JkL/qHL6vJtruGPQWwdP9tC9qaM0D1vc/6qYDlOR347rsL0Elqk/0VDnKolla1l5e7xzxlurQehJ5OvRuvKepCUCRe1P7LQVXbztW34cSkbd5jXV3wyaK7D8EH5Pjvqh6VTSfYa2O7SdIBhSkqjTqr+RgTl99LWrVtEv+HGkGhgbNPB6Uqd6yOWV1ikczDzqFyWPYkDh+ZC6I5GN10P4hGP8dvutNCd2LU+Gg12MSFv
 aSCU0lSo
 dsceZ7a/1aBMN/ZM8HIvcOg5TBoFdndvzweV+yFcGRndxcuat47+KXMeAZ3mup79bKAOyaJKDgLNifq/qjOwmjN2OvTeV3oKrzXjS43sNrJgV0/eh1oT+h7nzqYiNy4j4pKbH3UGIS8NNQdJR82KIOPE5Zft5+ICRDaxSDs8GwleDEDdikjzPYkHfxWH8YP74oSBifR2/xNLOJwuxarqkKOFNm4QtA+RTOGg9SQofxSWeNzMgdTsS2ifdT123eAZ4U54Xznju1I/u/oRGe1TnRcS0PPVRg/Um61BDl/OEx2rxBuMBSxOML3g+8n6PqZQQFG+/UJV21yUFRqBh2omy0MeAYcVcpwR6VfwAKVCWBUaEVwliLPdAaEPkSulg4t6lmp6vU4IUwsjPJDpEo6prBvurXmd97EhXZuZQNcoO6gPdFWim1OWmN83vKHoLwUE36MbLtuYQFpd/Qht2wSAJ8vY3TPHgW2SiSofNkAryBohatHWULN3An5FaAtuXZwc2f9W2f6N+gbaoSqvRJiIlCn9dKjM5n50AVK/TquKC8D+6EHegJHh36TguHdPx3NuVRuMBTqT/5TxwMjxgRUBB+3P0xpRihwqvSbqJxB6yCaQuS9pKNcBrl76W2kJY5Gxkk9Vgypui5uNG03RECPIVD5OG9duXwxf9rWPNaDHuX3MC+HvkpEOBffoiBKOQJvacy1pYSB5oilHsx1dLdWamQgZpD/lDdtnIipgmseUpbURgm1O8q9yMqPFXKuTzT16+UaKzL9sRvU2GpA3fMGzcqsfNNJKImwlPisbcm/KiAmLSlac=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 20 Dec 2026, SJ Park <sj@kernel.org> wrote:

>> -    # perf record -e damon:damon_aggregated &
>> -    # sleep 5
>> -    # kill -9 $(pidof perf)
>> +    # perf record -a -e damon:damon_aggregated -- sleep 5
>
> Looks like the above changes are not really needed?

Agreed, will drop these.

[...]

>> +``ctx_idx`` is the index of the DAMON context (currently
>> +always 0), ``scheme_idx`` is the index of the scheme in the
>> +context, and
>
> ctx_idx and scheme_idx are explained on damos_before_apply tracepoint
> documentation.  I think we can simply say those are same to those of
> damos_before_apply.

Will do.

[...]

>> ``goal_idx`` is the index of the goal in the
>> +scheme, matching the ``goals/<G>`` sysfs directory the goal
>> +was configured through. ``current_value`` is the goal's
>> +current value as used for the score, after complement
>> +handling, in the units of the goal's metric: basis points
>> +for the ``*_bp`` metrics, microseconds for
>> +``some_mem_psi_us``, and the user-supplied unit for
>> +``user_input``. Comparing ``current_value`` with the
>> +goal's configured ``target_value`` over time shows how
>> +close the goal is to its target and whether a runtime
>> +change to the goal has settled, which the effective quota
>> +alone does not show. In particular, the live current value
>> +of a DAMON-measured metric such as ``node_eligible_mem_bp``
>> +is not read back through sysfs; ``goals/<G>/current_value``
>> +only stages ``user_input`` values.
>
> It feels like too much details, and sentences are bit long.  What about
> something like below?
>
>     ``ctx_idx`` and `scheme_idx`` are same to those for the
>     ``damos_before_apply``.  ``goal_idx`` is the index of the goal.
>     ``current_value`` is the goal's current metric value.
>
> Remaining parts look good to me.

Will do.

Thanks, SJ. I'll leave the existing examples unchanged and
shorten the field descriptions as suggested.

Best,
Ravi

