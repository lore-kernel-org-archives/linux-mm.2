Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EC696606A6A3
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 21:35:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FKbWE4C5
Received: by kanga.kvack.org (Postfix)
	id 736316B05B0; Mon, 21 Dec 2026 16:35:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6E7256B05B1; Mon, 21 Dec 2026 16:35:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5FD206B05B2; Mon, 21 Dec 2026 16:35:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 3B6736B05B0
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 16:35:55 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id ABC2D1C5414
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 21:35:54 +0000 (UTC)
X-FDA: 85569297828.26.31111AA
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf08.hostedemail.com (Postfix) with ESMTP id EAF0E16000A
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 21:35:52 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FKbWE4C5;
	spf=pass (imf08.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797888953;
	b=8N/l9XZWiiIxFUsiGoCaC1qAWUw3s0ASdTGPj+JSuZPh0qL0ps2YgvLvWzTzqsWdEhOVJu
	VhYDRiS8JauJXxc3a0u30Pnl/q7vKaq5RtER4+jxzN8EP9ed7Cod5h/C+omv+Kyu13apOS
	38Uw77rtYvN68+upX5978LoRoEkd3MI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797888953;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Ngi7yMVUNTOQJXVJNAOlLGPegoXTJxuvoKPC5WbN0T0=;
	b=KTEs3p7MBP9EBCKEwJDxLLpPcOk5beVqVmWfKvvnv20tI9bDYIosZusR9EaHkoFIW51G9d
	pyZL6zv20AUUFMcqqRJpRSMj6UOnDwnRmwsopASds9o0Yo0n8tZdJB9SofDgmj6OWoQHLc
	hl7+F8y9vowhqqLVtIBxKXRi/O1UB0c=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FKbWE4C5;
	spf=pass (imf08.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C48DC44667;
	Mon, 21 Dec 2026 21:35:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2E971F000DA;
	Mon, 21 Dec 2026 21:35:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797888951;
	bh=Ngi7yMVUNTOQJXVJNAOlLGPegoXTJxuvoKPC5WbN0T0=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=FKbWE4C5ppedBetCw2msgCIzLa4FZ7u01+iYARntENHwkzpd9AzQFqAYKLt26NszP
	 vwCDzn46w2DyeA5Weh+rzeQ7YKZyEAdI4SqGfs+RPu4g9rv2PgsKE4pLfK5YgpOhmV
	 txYlc7o1VjWjYUvT3Kr+iwFOn0u+LZ6MXNvtiGTzRxNmYwROt5q0opl9K/7joXeBpP
	 ieSMntydXyXi0XhHoovxi/KLeElwPAcaI3YBWOkVm4AqcpPIum1G0yl0TlDAD+qGjB
	 uM8bcLXXwZTYBuDZbDUsVbr2k98JpP6o532I15EOPASiJXbolHj9AOQcn8zL7uzPJ/
	 VOOSJKcOxS19Q==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 1/8] kho: reclaim the metadata page left reserved
 after kexec
From: Pasha Tatashin <tatashin@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
 Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>, 
 Baoquan He <baoquan.he@linux.dev>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, liveupdate@lists.linux.dev, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, kernel-team@meta.com, 
 Breno Leitao <leitao@debian.org>, sashiko-bot@kernel.org
In-Reply-To: <305c0baf2b275db438dd4193136b03b3863094e2.1797802756.git.chris@chrisdown.name>
References: <cover.1797802756.git.chris@chrisdown.name>
 <305c0baf2b275db438dd4193136b03b3863094e2.1797802756.git.chris@chrisdown.name>
Date: Mon, 21 Dec 2026 16:35:44 -0500
Message-Id: <179788894483.2551658.8542818051030492489.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=516; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=2sN0fpY6pu68HIy3HIQKHRDYOJwNkdiUFEhSuxcUUXQ=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrKZuynt+KEwJdmEIj+uX5KAdKeIM7waV0hCAmd
 F7mpz9FGUKJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCaymbsgAKCRC7dyhM23N6
 3mmREADDOjUFEnyCGoHVPugbaD7+MhKNifei6UDl8TtlA5EM5t/b3/kjkjgNUGEYOfzesxu9JnX
 lpXP1k2vKWzjheIerkX6YeHpV8jI/8xQ74GEDZAaXbKlxJRTBvVZ7nM4X7LHVQeH8CAW7LwCrw8
 Ej5CgD3tVoMZUt9J15HoiXtY3a0CG8JY5hUznVW5aq8kW4gY7Nx+zoFWmy4qN25G8f57jtNq8iq
 gv7XH8+QwEwzHl4m7kXMTlLhl+lzlGiN2HTK0Y98PzFVJcDVXr/D4LwofSkGttAe/Jd+xqs3sBf
 frvh624WHAbyEqrEi7hAVuVFdb9wSjCYMcgJL7MC7vvZHkPS9B69GFohm2lCrOiZTl6nzSlFF5H
 aN2gki8qkQmp83fbWz5yLLZpYQKhIswmc09PegkKz5/MGZO0/N1S7p75+Ql5P/ajRLGjxcPYt7t
 d8tQxwSreEx9YNDwAWIq6/nuefPo1GSjgzYMXcmNZDnFvhZV9JKGGQGE0SDDGwVmqW45aWxRpFB
 tKxcDzHU/yuc9to1fR6yWn9w1pn2rKrtAcz1VvkDsiXGZPopprpRnly1FYhyWJw0KyJhhY6B8sW
 /HEQVCG5YhzxREW495Uv3/AtFVpwUOze+4Y8tQGVVXgfF8O4Bb3W+2MTK015JRNnNI3UhjH9ygo
 eo5G9w313J2r1gg==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: EAF0E16000A
X-Rspam-User:
X-Stat-Signature: wb71wfgc3hydph3755auxsn933zum6op
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797888952-357069
X-HE-Meta: U2FsdGVkX1/rWBABUX7SB3MQyDmIB584giLd5noYFxCXtIpszLjhZTJuC4iDJ6rCvT6/vOevZ6tVNycJ+y61sEiYQ2jGv0qlPki+wUQQ/Tuu+RVWrbsa7Z5Vfmwezk7oMwp0P4Gg5dAYeJJlyMX5ovwV7kt8Sn7rToT97cHzfV0rls/ei2VMlal/wg2TABJQy0jE65gZ85aWD4GkvsScUDCfYYD+83qGegsH2nO6DxG41q6bwqo8b9sr72hRYOA/qhm8YbJ7ZSVYQkTVJyqxr0PWx6DRvyaBE0KQLPgTIoSPyKPFisJy1HDHLykIyUKdNGicYbnHnl9yt0UZ2jj8yrlpqWIBhAI54wg9PQMxBlZAyUGZGRz/0s3DuAI5e3uum73HLsxf1XYWHDpKTC8V4Evi++kS3PymdthH72ynhAxKPxScoy2EmiKr3/r9kZTC/vAA7z6PukhylpLE/pTWkw7k6AN+v6wbKqV4H05yxDLY+ZL2N/xDjmalpWUSGiDcwWYmyHo2Z7m8SwNoMTEELvNF981VTrARm7HcCHUQe0BYgoilUyO4k43tVRbQak6htmyxoeXCKeJGJI4U2MQV0CPDWynBrQtJAqbN02VWSf55+xq2ql6Vmf7Fmc79vTJFXUdHTrFFzt6HNdZggXwX4FMsISTHR73sGScmsEgOIPkQlEEjDnGJ9g5sO2wwdHrCkBbPJOEABxY+J19dVhOGFxSseTf3wY3E5O0r6OEDs9INKjDPiN86rkpB/yArBtjviJP81FKvdcaXYkrMTJrGlqEmR0FzhrhKzUZ9rrXI5AfqwDoeIXJYNz8c1QCSpYu7opaLFcz7A/bV6VZ5lRC6B/wwfQcN1L/c+e2JnagD67puXoAJJvoiw6UT0prC6NvHkYkQFRnx1hdgCRWTw3Pmwzzpmpc8cw/bDNba9iD2Bp0hq6v/FJZNhp07DtusWFgtDSq5HTPD6aCOJ4lHqmu
 6UdESaW1
 XyqoOoOkprwshGLGrRnrCS/y0iA4agQfzd3HZi2qhoG3QoK+iv7M/uBAcKd46uKzVFnUBddK3+HQrLiQJXSs6cRjaIly27hJFZh3NSNIkw6AcjAgkmBlxYZ09pdE8gzE77gzhpTKV6XaCaCzixzJwqfTwrz6vlcxhraSkWp5REKftbwAeL/AoQK0IypqPjsZ/D+YNQHP4gb+qmvsC3W1iWyLIze/vaokIzKILrWs48pZ0gIz/JRJdYNqM08M0LEIJlAAYq5uBNPpUOHdGf+1Y3YxzxXf+M/B6d512zp1t3K9FyJIX7IOKYHFd9zNpMKa1UX/cluM0WJJ1kuk1yCIS0RolmF2nMlBv2wO6fahwnBAjYY3JJGQVF5utpwLk2Iq1RE3tJaeCTUOvL73jCK0gnm6NjwBtev1odqcDLfU5SkcUvG2leuqO+4EoOXmQTMr/zNbrmTPh5EOHfVH7urojqKm5+g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 20 Dec 2026 13:41:16 -0800, Chris Down <chris@chrisdown.name> wrote:
> After a KHO kexec, the new kernel keeps the page holding the previous
> kernel's kexec metadata reserved for as long as it runs. It only needs
> the page once, since kho_in_kexec_metadata() copies the previous release
> and the kexec count out of it at boot, and nothing reads it again.
> 
> Free it with kho_restore_free() once copying is complete.
> 
> [...]

Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha


