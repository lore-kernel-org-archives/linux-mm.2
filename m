Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6CC81606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 09:44:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cO+7FeHp
Received: by kanga.kvack.org (Postfix)
	id 39C586B05B0; Sun, 29 Nov 2026 04:44:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 325AF6B05B1; Sun, 29 Nov 2026 04:44:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1ED9B6B05B2; Sun, 29 Nov 2026 04:44:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id EAD8B6B05B0
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 04:44:12 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 6FFC6C0537
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 09:44:12 +0000 (UTC)
X-FDA: 85487670744.20.AD7A3C8
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf13.hostedemail.com (Postfix) with ESMTP id C0BA220002
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 09:44:10 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cO+7FeHp;
	spf=pass (imf13.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795945450;
	b=iTK33iLfJHM/XbMQQJSdPPzu/KtBwCZ/E7GjgN7C9QJwngObdpvWCX3GdJgH0Rbud+Fpmh
	BPEq+FwqzTsoFNvlkD2VjfPuSninOlkIZoPN7nN26zyF8MmHJaQqVpdMk6+UGTlPSgXZUt
	kcmUYkEoGN4o5+Z1j9PhrYVvrkylWrk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795945450;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/gJ3/KYwQIccGCEkwqOOp4/qL3uKYGb4xChcwrqC74A=;
	b=4JbK1+qxmU3SfV9AhG8wfx7C8rr4zb4jDqenU+rfckxkyP0N5b8yAiSQLmV/w5atXEQHDj
	3lCbunkKiXQ5naN5YUrsvJTGJ90yJyVOdZehGO7L0UpwIY+jIFWLFt3rzDxwcLFFumxwG3
	eeZNAwUMDiw8vKNHBe5V8XjuREhasTg=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cO+7FeHp;
	spf=pass (imf13.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 045E960E54;
	Sun, 29 Nov 2026 09:44:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82D211F000C1;
	Sun, 29 Nov 2026 09:44:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795945449;
	bh=/gJ3/KYwQIccGCEkwqOOp4/qL3uKYGb4xChcwrqC74A=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=cO+7FeHpVC+K1/qOYHjMGJJnQ9OHTS6ov46oy7TTpzJHeb36emTIV3HG283ePqBTK
	 J6fBswN4h7uBvFX2olTQll1Nd0EJFD0+3PMb0Dfee78Ec37yGVknvk9fg4juJzMlpG
	 By4i6t/7A+iXjkA0RE3Q9hwScFdGPVpvQoMKgpP4xxX8Lb76yFObmVlw6tjh2tdhrN
	 m4CiqGkyekpWXzT6EgFPs4GagJKX0zRLT8w45Rb8Zxz7IOM6oqfU2mboHly04mVgkz
	 q5dMOrnR2jdvZadB6b4F9kDgdreDIrmxFQDq/+PSEURSPn9d6A/a1d1t7et654n6Hh
	 VuqrOukyELe1A==
Message-ID: <cd105eca-aec9-4310-8479-4e33cee1f6de@kernel.org>
Date: Sun, 29 Nov 2026 10:44:00 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] mm/util: drop FOLL_FORCE from get_cmdline()
To: Chris Down <chris@chrisdown.name>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 Chris Mason <mason@kernel.org>, Paul Moore <paul@paul-moore.com>,
 Kees Cook <kees@kernel.org>, Willy Tarreau <w@1wt.eu>, audit@vger.kernel.org
References: <cover.1795891579.git.chris@chrisdown.name>
 <ee6684aab8419d0d4c7484673194b61c05bfd388.1795891579.git.chris@chrisdown.name>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <ee6684aab8419d0d4c7484673194b61c05bfd388.1795891579.git.chris@chrisdown.name>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: C0BA220002
X-Stat-Signature: pcwrb5s9r3366rrxhyomhh7cpynwy1c1
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795945450-43959
X-HE-Meta: U2FsdGVkX19VVyejTVLLdLr5f/tDp8slKKssVwe6yaPJ0hFYh5FcGty9UmOp6o19jy6UAUAwqdUkhSZ89brw1qr/lQ0bhp7olO62QhcoIzJ0dPMWKf3e4vhwIJSxodi1RPMOtZ8ayEa/LfsmedlrZPhSco0GpMb2gZDkgAyXaltsxtF+KXgglXEFbq/tlaw25qy7TTD4lUiw4btFwVHp2U2DZOA93d+5McBLil295qV6yvUt4APIkvNRlrsdWjVLfryrkUac864yc3vYm9RJzvXi8A14xuzgX+w2K/cfw0ak5P/nRCjX1CMyxuiLH+aaNnY0Y/pAOu2YyT5yWYOBXT2exCeh/7D7wMLJDdOpXXefbDEyJWNDcoKuGb5B/6QnXqagTZ1uLmHmJxOYb1m+/0lxUwGlPtfSZVbPKO1n8dsOrUfLC78vluil/ZqvvFaeXbeLbCL53f/73Epdw99I8LWj7jhnLcBjDikmSvJh4PPjM3ge7D2r7ASqyUfFdtK5P4jCQC6ZjoALcyNT7strtc66/kwLN6XnSI1iaY7kxeKd+g3idk5oBVf/u2moTr9kar7I/skElM20Y4Dg/ZSJZdT33/1QpRaxPR/r0JgpCFIdKQ+D2fwr0WI6dts39CRBDU3Ae/lM/OQ2LSqY5EY8B981x9K4x2CYcU/tqPXWS1LSeQ1GORanoXg81+J1X3EuOekog13KFZXwdo9JvOc8igFzRy35/QCQ0EZ5v6OcA73IQGkPy6LAaEybLolu4zt7xKckMjcbxaX3f4PRMmAbdYxixpXag39XBRQ7Xwje0egjrG/t9sB76v8ZQq56zaxqo9otLkqotuqQbrC4Puot35ZhBKDsbLcEJCoJshppu4yq8BLM5KtyMKM4Y43svL5dM/dSrOyxEg+OzcUIs6MkLMgPVNdkOFsAeQHUeeoihQZ9YM4bh0dss95R8K5wfiR6dabSeqSvEsbcSbWFqL+
 /C9cv7l5
 1QTnKOIrsFBD6eVt3JsFv7L0L7o/X+BitPG9KtMieHOjlS0lD8VWapBRmzxWqRYnAweTS7GRx5HkeDL/5JN2JB3qp5ZA4JEyL+Fd1AwQnMOyPqFAdtd0+5e40wXwOfvGTuAkic5NsF9f0/X02upCOcYUA8DYubY0bvp8YlXcYUd1Bg08qr//4d6VK8711k9PzISIirSMGSBIpFNeTkDae/kKjuVojVMFcuwOWd7tYiMxtFBqYoNJMOTsp3liCwBZGVl06z4eUsV3ZqDy5vyumiJmnkEdq3ujQlGilFa0t8vgENHf//jyqGWqIA+iJkdFMZUnvmYpb7g1zN7M8/8zShvjQ7tNBUKLgEjuVOqFPleMdw4+Cr04MiLC0KGEV3LQQ1LxQ2ZU5jgqFp3kERUHrYGdWcvteWfK+2Ju5m6VqURa+xo+14TwODqo5QPCE3+RlWS2QufN/9AbSiytRUvyl/0nCjjUwMKTi/OFBMFUMNuHPyAzrJdm4M+iDY+sgmtYOoKnJhjcHvtowQaSaNGxS3NpclxUId1zm/wqehMJO3N9B/00=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/29/26 06:51, Chris Down wrote:
> get_cmdline() passes FOLL_FORCE, so it reads a task's arguments even
> after the task has made them unreadable with mprotect(PROT_NONE).
> 
> It has done that from the start, because access_process_vm() used to
> imply force, and commit f307ab6dcea0 ("mm: replace access_process_vm()
> write parameter with gup_flags") only made that explicit. Right after
> that, commit 272ddc8b3735 ("proc: don't use FOLL_FORCE for reading
> cmdline and environment") dropped it again for /proc/pid/cmdline and
> /proc/pid/environ, but get_cmdline() was missed.
> 
> None of the callers of get_cmdline() are debuggers, and there is no
> reason for audit or Yama to see arguments that the task itself can't
> read. Let's drop FOLL_FORCE, which leaves get_cmdline() with the same
> flags as /proc/pid/cmdline.

That will now match what we do in get_mm_cmdline(), and I think not using
FOLL_FORCE would be great. Thanks!

Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>


I do wonder if there would be a way to have both functions share a common core
helper. Not completely trivial I guess.


-- 
Cheers,

David

