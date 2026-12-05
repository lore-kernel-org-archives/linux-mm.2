Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 82532606A322
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 02:55:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Gwdq2IO0
Received: by kanga.kvack.org (Postfix)
	id A4E176B00EF; Fri,  4 Dec 2026 21:55:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9FEA86B05B1; Fri,  4 Dec 2026 21:55:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 914CF6B05B2; Fri,  4 Dec 2026 21:55:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 718D36B00EF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 21:55:36 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 08103A02B7
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 02:55:36 +0000 (UTC)
X-FDA: 85508413872.09.C1E02A1
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	by imf12.hostedemail.com (Postfix) with ESMTP id 39B094000B
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 02:55:31 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=Gwdq2IO0;
	dmarc=pass (policy=none) header.from=163.com;
	spf=pass (imf12.hostedemail.com: domain of albin_yang@163.com designates 117.135.210.5 as permitted sender) smtp.mailfrom=albin_yang@163.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796439334;
	b=DA9F+8PAuIjOG0qnkxfaBgEAbnc5fK4XEaNgEr/X4ZF8hbkQ4pZoNjyotd4VxeLtq1J8RV
	KbvpJY6yHlTnt1CirVHu0bmEjTxncaXUAuXwiWqFylibgKij/OB3/nZd0Mxahi7QfTrXhU
	d3b4a6OqF/0kaoN/ryNoavLrMR6iYBY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796439334;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Jifo7Vwbcr1kMfjMtk9md1ZNzC7zRkKzhqWk4uwa2SE=;
	b=m0SmTW/fyTkxu6zIYmHSdaEzLF4ZCkG7U+gjeVBZwnLhUz4TImh37x7XU6vP0l5UjGBAFM
	yNsgvwns3w/IvQeQVMO+paxU+ubKzkqXoiOWASepIWxxhbkxHA65zySqY5vvk48lOyMbMx
	5ubQxeZzcnxgws4cnrLa279QVrV/ltM=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=Gwdq2IO0;
	dmarc=pass (policy=none) header.from=163.com;
	spf=pass (imf12.hostedemail.com: domain of albin_yang@163.com designates 117.135.210.5 as permitted sender) smtp.mailfrom=albin_yang@163.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Ji
	fo7Vwbcr1kMfjMtk9md1ZNzC7zRkKzhqWk4uwa2SE=; b=Gwdq2IO0z6LlaLcC9O
	1HkFI/UP9AXu7x6yzGJ3nQXGyBdO5z+zWATS5X/jF4dkZ9eGpjTyTMkTaD9575MT
	Z4RpL9UYveFVnU1GGtB0NYavVd+qGYsCOluwWqwZcLXdlDyrhEjdOGFeaYIfUba4
	1+7Cjy9ol0NcXKEGjaqcJ8IyI=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wDnbzcUfRNr417ANQ--.798S2;
	Sat, 05 Dec 2026 10:55:17 +0800 (CST)
From: albin_yang@163.com
To: youngjun.park@lge.com
Cc: akpm@linux-foundation.org,
	albin_yang@163.com,
	albinwyang@tencent.com,
	baohua@kernel.org,
	baoquan.he@linux.dev,
	chrisl@kernel.org,
	kasong@tencent.com,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	nphamcs@gmail.com
Subject: Re: [PATCH v2] mm/swap: skip devices without SWP_PAGE_DISCARD in swap_sync_discard()
Date: Sat,  5 Dec 2026 10:55:16 +0800
Message-ID: <20261205025516.308616-1-albin_yang@163.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <axJG9m93sTXfrYmU@yjaykim-PowerEdge-T330>
References: <axJG9m93sTXfrYmU@yjaykim-PowerEdge-T330>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wDnbzcUfRNr417ANQ--.798S2
X-Coremail-Antispam: 1Uf129KBjvJXoWrKr4fJr47XFWfCrWftFy8Grg_yoW8JrWUpr
	sYgws3ta1qgrsruw47Zr48Gw4FvwnxGa95Gry7Gryj9wnxGryFq3y5CFW7JFyqgrn3AFyF
	vayUt347CFW2kF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JUpCJPUUUUU=
X-CM-SenderInfo: pdoex0xb1d0wi6rwjhhfrp/xtbC7xUEpmsTfRWTxAAA3f
X-Rspamd-Queue-Id: 39B094000B
X-Stat-Signature: b4cn98n3tii7xqq7n4rmeezyi47qfoxy
X-Rspam-User:
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796439331-94463
X-HE-Meta: U2FsdGVkX19QPBY1Nmydr/vRVS5+BA4T9AwLC1J7YflFc/y0o8hla2A9sjhsUQ/byDyHQP3O4C3Lz7uvi1NfolLbs7pq4/BFs8uWr5EhI4yNZcuRCUhasBS38H2CUoRncm2CGsGr4WqvC0mjyiG1a/AQABepbjgMA2c7Ck45F6ywvJ7OZvlCs7OT6VIY6ioSlwx894jDDxo86kdduCNKG01TTYIoeWEpZF7joX5KEFgJHoCdJggemCdVP7pSzbwTlKcKlF4N1ZnN6XJ7L8qmagDoPIa4yYX0rvi1GjdUesCnAHIkaucUiK71Ic9wuOiIrRYHM8my5oJGAoHdmLOWGRG/H/bAgbXysm50TiZ5VhGMc0AGe1dUyPa2mPDVLNDvzaSrWxAstT25YRwyhNVHVvI1nQipVkfj5Jl7G8vSyYk2IikaBIidUGrbnUeIV1zEyEuZYv+zUcNZa6U6ijBsx0gfIbYjuQlV2q6xp70ckgR3sj2XKSuFf4JAcHJfUfmJA8chuOKIyY2PlILSmRMIbNZoztCoMJiXDboHptp/6U+6HDGZhMLjjOppmdxmflszQYNVN5LJHMXs5ds7tSgCZxwfJp2RtBO6dtaWp6sewrRH/Co0cp3STSPQ13ZMdhwssVvAXHgx0mhKRGLa2n1a70hg1CG79MtJjTUR0d8RmF1Z3/j+QgqWpe+yUIPJpDpL7+L1N6QUpAy3rYEe+JyZE4kwsW0fQNCUH7+WLwpqAZokcwqrTMyxdbZJEdwxYiiPDiVy6KvZ6SYgcDTOK3bQJ6IpKDtYTcT/HdtuhELfgkjZxEaMwgFthJBQJ0eIwx/+nWaFZXkYOIzTd2ldIPzIQScXFGFWaVujpYxLtqDIshc3/dUE5l50TtuGe5qKFNHtyqJLHfS4lgUFXnY8kahNPREZ7Jbke3fbSU4o8F9yFqDhFC1LJwzIp6VuVzXTs8LJv9j5lK0byumzNuTDFsl
 v9F0DzaQ
 R6k0+L80VEbtRMpNDJjhSyX4FrdR1RK0IXY6JvbO6qYhal8Cb2RjbwqgXxycATgQWiJufmgDv/rqehjx+jrXDSsm22qUV8cjXgYEJ6ZrU/GNXiwGBl8bLXF7PzqUZq8Cwjp8SoCis6dF6nl5muHN7Z8NBkXYBX7kgQqXah2zj0qzf2qpLNpoW2rjITmBsoXGd4wTaHR7pjFyg4XW/BpjXsQ7YsDvYtn1XOB3ZuhEOfFmZrn3/w6iTahNVVdIKdY5D4JCbMYvUckVVoZdGwn08k0OPqdDyCAFHxYH6WBufEZzvM6IP14qOxRc3GhjaNuniA77QL4kDRYAbshKxNJzMqkwc4n/XT5h8C52zB37Z7JYxSExdxhxbxDTjIAS2kM1112SYioiJJXf2p6FAMoimfP3eYmKj8ft3hBxrKifErPlGbc6Z38lMBxnbo+glyJmuLpXUNJwY1ZmJafrMA02CAFc1aCN62vZWMrgvfBd0hTDTq1/9l+52fIKHlxBFXswYwU17
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Youngjun,

On Fri, 4 Dec 2026 13:52:06 +0900, Youngjun Park wrote:
> Looking at your use case, there seems to be no discard device at all.
>
> What about counting SWP_PAGE_DISCARD devices like nr_rotate_swap, so we
> can skip the walk (and swap_lock) entirely when it's zero? Might be a
> bit local, but swap on discard devices isn't that common.
> It is just opinion for curios about your thought. no serious consideration plz :)

Interesting idea, but a counter would need to stay consistent with
swap_active_head across swapon/swapoff, and it only saves the last
lock/unlock pair now that the scan is down to 2 operations.  Better to
leave that to the structural rework and keep this fix minimal.

> This inner check should be redundant now, right? Can we drop it?

Yes.  All runtime writes to si->flags for an enabled device hold
swap_lock, so the loop-head check is stable.  After the unlock those
writes only touch SWP_WRITEOK/SWP_HIBERNATION; the only runtime place
clearing SWP_PAGE_DISCARD is swapoff's p->flags = 0, which comes after
percpu_ref_kill(), so a live ref from get_swap_device_info() cannot
reach it.  The inner check is therefore always true, and is itself a
read outside swap_lock.  I'll drop it in v3.

Thanks,
Wei Yang


