Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A7C96606A321
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 15:35:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ryK9i8uy
Received: by kanga.kvack.org (Postfix)
	id 482416B05B0; Sat, 28 Nov 2026 10:35:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4335E6B05B1; Sat, 28 Nov 2026 10:35:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3494A6B05B2; Sat, 28 Nov 2026 10:35:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id BBDCF6B05B0
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 10:35:07 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 39573A7D79
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 15:35:07 +0000 (UTC)
X-FDA: 85484926254.18.343750A
Received: from mta0.migadu.com (out-39.mta0.migadu.com [91.218.175.39])
	by imf15.hostedemail.com (Postfix) with ESMTP id 24BA9A0005
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 15:35:04 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=ryK9i8uy;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf15.hostedemail.com: domain of enze.li@linux.dev designates 91.218.175.39 as permitted sender) smtp.mailfrom=enze.li@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795880105;
	b=NBls5RyZttPykCMVugkF4fv1Lj0rjNgTrHvaRvOzPH6Qj3qOfN+CII6h12/tDmC7h8G6gY
	OiNJnGBFNVAlJiTDelGKIQaSiZ7oYaT+qAlgTeyN9a4wtK8MYAX5DvYD4Gx9wX5/gjXExM
	ol91HiubDlE6pgjCk+b7cqv+2FQJpSY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795880105;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GwsuOvjgHntc24/+jtBIIyAjxkIXD3xqbEf4SdNzPy4=;
	b=Dteo55W4hEswNCF7+zYy35QbT8B792CYkb6Kvxq2nC/QBDEKI6Jzeyz5fisE7RwKZnlCPL
	6iCfxqwtyZ9gDp6eJ+Zb11fpaYRODnRlPhX0Hur5LayOmq0cmt3x9KkKV1er/nphlmWP3U
	cMKA3PZHS9HiNp/rUjGrTQnPHwegEWA=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=ryK9i8uy;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf15.hostedemail.com: domain of enze.li@linux.dev designates 91.218.175.39 as permitted sender) smtp.mailfrom=enze.li@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=JE5aFl5Ux22r+Ify2mYQEna85pPVFAuOlbMUhQoJWTI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795880103; v=1; x=1796484903;
 b=ryK9i8uyAFVaUpCqU3MvBMjazE/a6uyokho0bLLhqSpOUODsyYP/ge3aYq8FudpMNhHcwPDr
 jFqOZKcA4w9KmpzbP4Y7iZA3eG11u2ExlbtfPIJWvFSFouX5J+LPZMvww/js2EpKX6PmB6BUPIR
 wX07r9zmrLPtK/jvdD/AGSck=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id b8536257af4a8a07;
	Sat, 28 Nov 2026 15:35:03 +0000
X-Mizu-Trace-ID: b8536257af4a8a07
X-Migadu-Flow: FLOW_OUT
Message-ID: <5ce65f9d-7125-4e05-bd77-a47de4ce1732@linux.dev>
Date: Sat, 28 Nov 2026 23:34:59 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 22/27] mm/damon/sysfs: implement report producer
 addr_{start,end} files
To: SJ Park <sj@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: damon@lists.linux.dev, linux-mm@kvack.org,
 Aveline Noir <jm5905938@gmail.com>
References: <20261124153636.91854-1-sj@kernel.org>
 <20261124153636.91854-23-sj@kernel.org>
Content-Language: en-US
From: Enze Li <enze.li@linux.dev>
In-Reply-To: <20261124153636.91854-23-sj@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: q176zmmhghbhmgdec3aopftxyinqw37z
X-Rspamd-Queue-Id: 24BA9A0005
X-Rspamd-Server: rspam06
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795880104-952016
X-HE-Meta: U2FsdGVkX1/t4dpBJWCaHWVraSAyXjf+iLa5G4Kd2VUihbQ2Zel8QYk/BSgRBDezPxgMwvKX2+mhJwZlZK+JM7KWtlwDEzR+ev8U2Ucob0pzaPZlAxu9/deClBqGZakEIyPIJ+6qz4VDJGXWv4T46LeIKhI/GEa0FoQZPAkLC59vWZztuMNnqe3YmCTAhNrLFWehsq/wWfy8BfMIOPd9D6AvGsssm3JsGP+UeAvM0je2XWuQDlKUPar5GftYxGbtIh16j6Y9fGAKzPuSd2CIOKUtVMGjzCNNiUxvBQdKeqFdv0lhBk3pJFMph8NzsOk2KO1qUy2FWT8sWzp72xabIcVBTMhEqNHVLIkyDlizy1E6Im/H1tBD3HYfW56FzyTQKT53vDegt8M5I/yX3bFXN/UdcAbcXL7Mob+Rr02yR/pDZc/yiex9/zC0JlCxlEDOeWGCp8Q6ao5uArEnzHDadr/EONfYbQ9pdYTwAtMeFes6JN952WvZXx+G1j0yKpS6G0CfqKASZ/pfxra76DOiPCqAeo1kMNEEYe1mzEZZr/w2cZOCnysSNd7lbIrcI6y1CWq/72FILgtvPMVBZ0HChsx5ENHQavlOlRtgW9h7OqJo4lDhwf9k+r8N26meUV93OvftlimanQxASs3xV8k4+ZBXWQ7SLVnt+FKaV2ekWwCqBwACpngyuNfglKNyjuNsw9wz5mjWQlzmFW6sSOUeLGiLKWfUkXrZpvR38ddpi1YrIt+MTTHppxvxg9wt8KE2m/O4MuCG9QjfQ6RYhAdXsrbjpNU2BudIxehvJaQsrHWS0VIL9Goe8iuAbuhNpm7y1LT7u45Oq6h/8eyDzF0n5T2oV5T/wucMrV19ptrEWaHjBZJcrEvI/2WIpdjBCiPe8GcEQRAlarXBwfeAkU7sETHA2a+pU4mLxeApwr/tMBjNIjzTmOpiTzAqTewK5KhIz1I5VSeLNltHcKGY36L
 qSTEsTcq
 iyn/d4PwVC8ZLJIs5QlX7/Qx/47JtkQcP2jAWISRiRYHPSEH4fQf0y4NBVMsLU1JGpT2CXBeqXvlK/8zBj6UgFhnpptC32ULxuqLNhCmMjuI3rRlt7ON7AKMtxtt4mgwKLi8oRHqRNEB7J7uycvHV8b/DRzhR8hplLcAg8DVFiTKcVenkxXM+A2/dPq15X7a3foV6rmEcdKK8ioV+OApLrxVY3FaCx3CFnojEWPFfSuBrNQ4kX+BJAkQWHn0b1uDv6OjutnkuYS4Hi2ARlezBThMDxPRwmD3vzphBm98CSll+cZYzMn5RQ1aQjCtBXKmpzGXiCUaO5tIGhG2/JjWT43g6OejfJQjWhCvYLnBstQCFw00/0hmySEThDm2weu5MT1BwmQrmvFp7d7JvUocpcDbHy0ADker7BEiX9QQey3D487lWoLMg8pb7PZROB2RXfKGncONh3ghFMWB1HSpSKfQA0UrTlpqv3ZQj+OW0YgOSJKm0fg0LaH1B51v62VKBuHB050RPNvNbWoEFpDbS2fZT5s5MKaZjL1FQQpGN/Hd4IjQ5a9k3lDfwv+FIFZTFzXNGTrGkmsJ791c=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026/11/24 23:36, SJ Park wrote:
> Implement addr_start and addr_end sysfs files under report producer
> directory.  Those set and get the address range of the user_report type
> data attribute reports.
> 
> Reviewed-by: Aveline Noir <jm5905938@gmail.com>
> Signed-off-by: SJ Park <sj@kernel.org>
LGTM, thank you!

Reviewed-by: Enze Li <lienze@kylinos.cn>

Thanks,
Enze

