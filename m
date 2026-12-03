Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BB4A0606A32D
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 15:29:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I1O5F1TU
Received: by kanga.kvack.org (Postfix)
	id CDE126B05C6; Thu,  3 Dec 2026 10:29:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C8EA16B05C7; Thu,  3 Dec 2026 10:29:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BA4E16B05C8; Thu,  3 Dec 2026 10:29:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 904AE6B05C6
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:29:08 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id D2FDB80746
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:29:07 +0000 (UTC)
X-FDA: 85503055134.13.E134AB4
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf13.hostedemail.com (Postfix) with ESMTP id 250C72000E
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:29:06 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=I1O5F1TU;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796311746;
	b=7h34zL7FpJ28NN2J/vZ/12s8wGbbkXFVH5S4sj9KkpPYtIWwfz+Cq1bhUN2lysU1KRcoNY
	w9xSa8E3/j1rYiIf7c88YHJ2pFclS3OFe63LiNG6qgAHXlVTpQNGHWLRw2axeARHkxW+0w
	/kpE2zfVuWGKKRViUm7hpaoNUPvhpGQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796311746;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wOfl/7P/wMXO7vEhOEpdXD/5EOTNVIHn8uNjT9y1qwE=;
	b=u2/+B/N0UwkLc0yj6WiyOExqQSPe3g+nBrjdpFYEsjhpAYQv44yRt+I73g/O0oKcqzUfB5
	X5FdL/KnCQxTS3htWqUencCmtlBMMYs75e5ybEz72gQIg8fzaw/13aKzfZsv+S1j+r/FB8
	2ue3I5iBhK1+jdOptljSCqLxFr1uwPk=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=I1O5F1TU;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BF9636276E;
	Thu,  3 Dec 2026 15:29:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D31C61F00923;
	Thu,  3 Dec 2026 15:29:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796311745;
	bh=wOfl/7P/wMXO7vEhOEpdXD/5EOTNVIHn8uNjT9y1qwE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=I1O5F1TU9qXQvUQxnesZV89okMcKcXAHCNBZ5nV0qa/hh8X+SH6x9aDl5FM09I37g
	 5VXY6iNHQ78sKx434VwfXYfH/VbaTwmJxxmXMLJnB8+7orR/HoXXoGVQ/5/eBvom4o
	 toN0AH9uTKCDFxkxZ7zMJs0zvQLa0f1bgnMsbbORmrag4HYh/Oi5gHUe7a8Cf9pzSE
	 qfvKSpj5az6lPjpyn3kPEkcwsfKQDAtVkp/hLNIIezEOY1iS3Pp1IhOCuK1ek17B/f
	 HfWNPVrSxzgHX6l+lamkKFTgnyDoq63zR670/TApGH9qDxZMs/x5tIOJO9+7ntH7oI
	 AAVdpiqM4j4Tg==
Message-ID: <fe1051b7-3902-49c9-a984-4101e17b3d0e@kernel.org>
Date: Thu, 3 Dec 2026 16:29:01 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 3/3] selftests/mm: skip the ksm PROT_NONE test without
 FOLL_FORCE
To: Nikolai Dokutovich <ndokutovich@gmail.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Shuah Khan <shuah@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, Xu Xin <xu.xin@linux.dev>,
 linux-mm@kvack.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261201191644.44219-1-ndokutovich@gmail.com>
 <20261201191644.44219-4-ndokutovich@gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261201191644.44219-4-ndokutovich@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspamd-Queue-Id: 250C72000E
X-Rspam-User:
X-Stat-Signature: 1k31c4n5qdrggp3o5166zjwrcbp67g8e
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796311746-922563
X-HE-Meta: U2FsdGVkX1/johSkTPQpxBBwOS07m4NF5Du9ty2STF1dBIn70ok7gSjHTxfJ3NT9eFFMY9L/PtxLKh1ovUEiueoDp9QcGfYtkhLCkLYjkUwNJj/VFBpMomhVQz7XzM1L4f4eISssK4xJgIukFquw1pak2B/lppL1h4DW5r0yCUf/slJRrpVajTrk5I+VAUTHeNdTbTPMs0YOSj/orRkPK+2D6OGgrLNOmn6pdmFbKq7u0Did8O4u2zIPJy00Sbp0cMCWknhWC92ul/WPNGzZjblNJiUiyaeTHEZj74fsi0WnFoY6krt9R2mJ6ZHPCbPRYzYc+ptPOah0v0vl9uTj8rKH4+zoBEXmOTtOfWqe3hhfsWRyDgBHkKcDGFnrO1pSgn7np5xKrbaVNTJSPji83W6EjIjRTBqcI7jfMOYRh9FG879xBS+WP3e9TO0g6YH/JkoV7WDgwiX7xP5nKw6mjkZVUJDrG4UfRJHHfPVKK9nOfheW7Sdzl9u6qxXUMTacMSqRuAYJrt29H79hYfYOe2KIDPqsrVCgCT+BV7FKuiD9QnKLAps5lIit52l0W/krSgr3V3Jba9z6l/HRkF6GPHFCU2J8piGeWQVOVMawI7e4nOiHEMCaHzlawJdDS50CH1i4og6b4RAh9y7M7wy3bJsFg92rtYXpdRY+/kiHdG74Nofk1VX7vjM3cc7tFUzCQzUJrJVgp5bGGLNOlMizk4XoW1HCNiSMm8Ob6cyPlszyPV23Vrgch8FHivSUlzQGNsSVNDfDZ6FcEklHTLpHsLU3SCG5Lda/7kTUfqRCVIJ0lzEqW2nmDsoiyzZndQ8OKzTUEtWMmk4YfV/VoxlRR2mgK7yz4g4OVleEiWp5IZKMlgSt/kqfT4qdvaRr2Nm2374eUQMP+6kkJvW/0BG+mp0z21up6uYtq7EyOu/ehLlIKhoUZXkheZuUI8onbJmYT1hP5vdSvP7k3BTihlQ
 u+KsSCqe
 gSC7S4ocmlz9Mujz13jx1szFW7JSOltZF9aA5ThxUgIG85RBqqUy/ZBwYIj7MFssbJTEXBRg7Nugw58Z3WNTn13L4pZ+n2oSnfe3dxJ5FvQcd9zY4262ol75ypF2YRf9lGph8gvtOQujrz9Q7KdaUWvQydC4HUjCSuSp5tQnOg8CA0dOkIRLiyNuVaBaOhJcPeUNqU4ktZQ7wQKV3rNZ1ssJLO5h3+Dz7Gwyb227QuClxAS2YiVR1/Uz9yYD9/ezAZN/sV8mZDajfo2LYo1hWnRjwGVhgU5DGPZoK8Q4SEZuuAXvdMBdTJ91YUvivOr3YwIPoeWEkW9hLuERssT2CgVb1QvS8tOnjU5sCiVSnawRJWlGQIkrP30V8YNviQnes+C6pt8GxJzf8xYVtjxpLNSXDIcCZMREg/IY8tao6frwl+oTOxr79oMDRAKi6k/UJsivy65nxZpM1uPc3+LYaH3vP4+fIvbpUJpEjwLWYhhlLRECFU8ra36oWAHTuMxk84ldSNM8izbzxcMLcd3+3NOpvl3YXRO0I4VTVUFomRPnPbAPvieY5JCL9IIz+ShXB2rBi
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/26 20:16, Nikolai Dokutovich wrote:
> test_prot_none() fails when the kernel does not allow forced writes:
> 
>     not ok 5 ptrace write failed
> 
> Check the permission at the start of the test and skip instead.
> 
> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>

Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>

-- 
Cheers,

David

