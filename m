Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 45EF0606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 01:12:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=ZnGBj1X9
Received: by kanga.kvack.org (Postfix)
	id 63EE86B05B4; Mon, 14 Dec 2026 20:12:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6165F6B05B8; Mon, 14 Dec 2026 20:12:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 52C456B05BA; Mon, 14 Dec 2026 20:12:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 2799D6B05B4
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 20:12:32 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id C1817405BC
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 01:12:31 +0000 (UTC)
X-FDA: 85544442102.07.DD2D429
Received: from outbound.mr.icloud.com (mr-2001d-snip4-3.eps.apple.com [57.103.68.76])
	by imf23.hostedemail.com (Postfix) with ESMTP id E4C4D14000F
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 01:12:29 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=icloud.com header.s=1a1hai header.b=ZnGBj1X9;
	spf=pass (imf23.hostedemail.com: domain of gero.portela@icloud.com designates 57.103.68.76 as permitted sender) smtp.mailfrom=gero.portela@icloud.com;
	dmarc=pass (policy=quarantine) header.from=icloud.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797297150;
	b=t7BFkUsebRZvMXXcmYBUbInSqP5NPsQxkhCuH7pIKLL4GQ9NS59odWj1B6/lNrO5myz//G
	Hm4OHrgAuQ7ZvcvC2jPtZBGtx41/FqTojD15YtJnlA7ifgPlxc4XOu0Q09ujygxhywVaLI
	Khr3ZkFHgkyBw1ffKStDG97GBdmkbXw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797297150;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=eF6RLXF45O183ABFjVWnDCy8R7BnYrrcOEzQMaruntM=;
	b=BQ7+pfwFW6LoXM96JkwKngaeMlvIekbz6y9YJcld65fR5vYsJHsluHx5j7ORfrT5f1Yo1m
	OaxWjx4a1PLisRbIYL1KgZlG4PiLe9vZ1otQZnVwq/ZnKmbEsUidx2vdkV+lGSu7gvHTyQ
	GuBGBC3PEZQIT84M8TYIdRigCGD3Qsc=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=icloud.com header.s=1a1hai header.b=ZnGBj1X9;
	spf=pass (imf23.hostedemail.com: domain of gero.portela@icloud.com designates 57.103.68.76 as permitted sender) smtp.mailfrom=gero.portela@icloud.com;
	dmarc=pass (policy=quarantine) header.from=icloud.com
Received: from outbound.mr.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-2a-60-percent-8 (Postfix) with ESMTPS id 984D3180009C;
	Tue, 15 Dec 2026 01:12:27 +0000 (UTC)
X-ICL-RepId: 01a27742-0e8f-750b-984e-29bb69c0aa27
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1797297148; x=1828833148; bh=eF6RLXF45O183ABFjVWnDCy8R7BnYrrcOEzQMaruntM=; h=Date:From:To:Message-ID:Subject:MIME-Version:Content-Type:x-icloud-hme; b=ZnGBj1X9yCmLMc8aUGcXmxWhgbPL31UvlItGWRqYBhVyYpwMQ/nkcTxIVVk2Tj750ZpQGuOUISAjvHh/4V8WJcLlggq7Hz8sM4kx1Wcfx708XpAVEHz1LmsA6soFxud7D4poI6fcjNLVZeYCnAicM3Kdp23fKGq2+CcjUGMzcNHo1P4KHQ2uRIv2M8A4LSIEX5CjL24teA/0r/pc2AdKBMe+vrAzC1XT67WrxU6Zrsf7Kfq/pKVTqjb6u0KbSi65QPeaboRbBI47NXw4GTzZFBfMXDGEuG/YDBawVDow0ILibhUlkExziR0Hd5wKoddoOOYU4ZVY+CV5iNcdUxjLfA==
Received: from p00-mailws2-7fc9c78549-msd5f (unknown [100.81.44.153])
	by p00-icloudmta-asmtp-us-west-2a-60-percent-8 (Postfix) with ESMTPSA id D85B118001BF;
	Tue, 15 Dec 2026 01:12:26 +0000 (UTC)
Date: Tue, 15 Dec 2026 01:12:26 +0000 (GMT)
From: Gero Portela <gero.portela@icloud.com>
To: minchan@kernel.org
Cc: senozhatsky@chromium.org, linux-mm@kvack.org,
	linux-block@vger.kernel.org
Message-ID: <a1d4e7c9-ceef-4edf-8090-6961be9c88ce@me.com>
Subject: Question about reviewing a ZRAM selftests improvement
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary=Apple-Webmail-42--c0eef9d3-153d-472b-9dae-53d0a30e4ff0
X-Mailer: iCloud MailClient2646Build54 MailServer2650B10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAwNCBTYWx0ZWRfXy7z4EUYqIVXx
 7Vi1k5WRxKxK/Qwla9gKcFKOtntIjHmyS2xTB7o62o7QLoK3aVCjTttxvjPXe/eewvMA3dGytIQ
 jW483VaUW9VIHtC8eMYgvjg5u6uacHo=
X-Proofpoint-GUID: Im7XqsdWCpMLogAioCKcrmMUu3tHRao9
X-Proofpoint-ORIG-GUID: Im7XqsdWCpMLogAioCKcrmMUu3tHRao9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAwNCBTYWx0ZWRfXwyzDcT5Ot0g9
 7TsEE7siE4grB4oqDXCUO2PAbf4aamfjK8Opm0eIt4+fOGv54xh8JzL/kak8anIZ4GKA4kcXJOQ
 CKcGLSkLNmp+xxkU2tBBzZYsXEepSJYMs+8ANqHgFrA8DCJ9NvKjM1SzSF9UgNzO8Y5Y+F7a7YD
 7yivhQf6DPRW2ojUSgIpnhc26SiwycSbIOpAYmqJB90fXQGfGuDgXWu2Jn7vPH+iyPUXX0VZG5c
 YH0iGJh7d9e1vBjTS9f/gQ5lBLd7GZSsd2j3NBBZP4syPmrhdseOUbRgTqf5EB7HSSjXZp2MCIn
 X4hEtlF0di7sg1LkiiX9donm6/mZYlfebEGOZ8tgAX8FcJqaQHmUoaxTBF91aY=
X-Authority-Info-Out: v=2.4 cv=IJCXmQvG c=1 sm=1 tr=0 ts=6b2093fc
 cx=c_apl:c_pps:t_out a=VIBvfxVZLSH+SK6saaFYJA==:117 a=pUM-KoujPXoA:10
 a=x7bEGLp0ZPQA:10 a=RdjXe6cOrfkA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=FseGFa0Ubrda8wqeEFuV:22 a=XGALQVQ-rAbCEoqNnscQ:22 a=FhLDKvmlkUbjWlP7Lk4A:9
 a=QEXdDO2ut3YA:10 a=1VTIe6yIBi-2ljbmN_IA:9 a=4jOc9uv-AOWK9pbZ:21
 a=_W_S_7VecoQA:10 a=zY0JdQc1-4EAyPf5TuXT:22
X-JNJ: AAAAAAAB9HsEeP9l+/BxREfcJBbAksDyj6voKJ8YotXbkxULCtkr9mKJRY3czL1XSp0Jfh
 UdhvopwM5ObUnkvQTlgWTQ7TMDl9ymcV7KFTihQkHOoOknSEmcwLW0qnuvkZ0WxV9YGIkK
 dHH1JNpSWr1PENxTOjDhaVcG5Yq2kfRGwGoWPsJl/o1gjxM8wuNuLoGvrt7/KAoFAM+eye
 kZSloU8FrKO9/cHpkcqFXpMQPpwjrcuYGGLYllumqwsHsJyR0htcfghMobpwxT+SSZ7PWk
 sak6mqWwODjoyhu0H/nQcRVq9rMHnOWZSLmJ1LjvUXwMtm3v7kdcYOnAZkrc2iqieWTv6v
 RkJy5M9rkVC/En4iGKsXLCalgLFH2OcPwa0Q1R/osy5smEdypJfg9YKps0NqIgCESkx5hD
 1hMNRhWaHqI3v5G6mJzDV43ZsStc4xf/X1ejF3HuMeQcTD29vvdCWMU/oOieoABD6YKNQt
 zUPR+kIZjOqB/734GIkhmX5apfgzgX2Ay/vY/APC7UcXS63+m44Z9mlHBdNr2KIOr0z72m
 /GYqMYmHwIDgcs9kNBDCL1GU1WoPDff+Fvwt2kVOVpdx4QuyNgTMKdvFc8Oqc4HMyeQNLL
 VbBVKz2O1Qoz09YsgNq6Cbi+07unTQ3MNYj9rbGblSAW6esffWZY76cUteoTV2KZhKkCCC
 kx+GMP+qGcEHKOEyUEk2y4nUM8rh4/35jJHUjbOA0yaq2qljA86oXyboNmdfdCYPR/RNWr
 hAdD1GN7BJPW1jwWwtDAhM4J7+FPPN4kCETdKz22/PuubAoqY7BGG5oVt2+sX9PYmEHJaJ
 YuvZwgDSNEVVbZ9zIBENIpTjqGiA9vnlz+qRc3e6jQsKA+jYoczjsQWsKMMhXaXBspD0V3
 V6t6J+cmYeBP3abpMCjepsdgBXw0XCWyoFLFtgF3L5fHwG7KxoSUwDInvO1hIlFKv/F1M1
 RLqMa4Nptqso/pTlFan1o+kZ7SIiLvlwNbqvUPEk9xWq+KPigE3Q8ppFfWqQYFKH6pdsYo
 0cfwBdYmU5hTnYRapMw0PsBqD9/9Z436GoePLu3UiH5z/CCAbShU+6n09QHbtQxZEahi0G
 k2C0VbZZmSOm7/SY5ENyTzvo2I69b2Fd+/tWO0lXBv1rC6N6pfH1OBPVPjQP0YuEVv7w3Q
 EppZtmdxxm9gLkjVMzjEcA4OaY/3CkV4z95382lEzdbOGhaCM2q7V6HJ+IU81h/q9w5s39
 AhslFFOM2APO8zI5tQ3ViE2M/rjPm3TcPkRt3DSZ9QM=
X-Rspam-User:
X-Rspamd-Queue-Id: E4C4D14000F
X-Rspamd-Server: rspam03
X-Stat-Signature: 1ztt89m7e3787o3h64a3wtszex8xyhs3
X-Spam-Status: No, score=0.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797297149-169396
X-HE-Meta: U2FsdGVkX18Zil0hnKRAPXcXghlLrQRw1jKbu2KR8RmVjDgxzoY9+lK65UqyS8+TsYsQpRN7jm2m4KVD6CCHdqK8nVan074YwR7f/8pCkRSftK+g6JLMuKdk50em6lgrERJZ232DR7sDvym/9s2diYHoiHx6BZ7htMmzw13BoSZyeazkrq5bRTbLHOFYQSuQUN50xp6UGWY6kreBQWKFd8k/CkCYkgaKGFB9E2ziIlQkEdokTmO6M9M3u6GGPGVon6JxoAoLGSxYeeZKEoen5/a1+5PNN1TyT5BJe4hs1Mx/ymknLQw61DKmhLTO2DkZbXCCBzwUbAieOUrVilqybnfkLsx4/rvHglcOmenOHnTuPiLHMhNulSBOpOQ0R54jnPLeulREATM2qqo80wi2WfuFXGkXOEtWPjKq5uhobV81ptitDutaFaJC4kr9ruWNg2ekYFF0RcN4ObpZ9CDr4WsGw7hm/xfIP8RzHy+wezDTYMRhpkUiI6IVbWZeKKX6Q3UfAlPB2T1ofNz4Hy1xP8e0D7ff9eB+0iEnj4XyBjp+NWt5O3Pu10P3KxFit2g98cpVnZn2RpRFo5NREAYXBPvsL7K2Ubn8zZHXAHC23W3UW2gZimQ1nyPMHirl5Yf6iPnltA/Y3PF30c1ikTkfkO1AhKvtp5sZ6zl5YyPU3Jqd1W7BZrgIj7Cg/uevnFlbUUpfUPvuJVmgW52Ex56O9ekxG8Ano3VKz07d9FPI3lB34xd2421a2HRUEADipJygLJ47GHUPrjQEbiafIP0cctG9aCDH8Svt+iMlWzR07DfJD3y2Ce1BZobMSxJyYHHGzd4zbjv9tg9WReJjUalGc5BFJ1xMBzdF8rlQXFmlZQGgK1jst+ebahuoGeKcJsp0F/I94NiLYk6rXREXS7FMPzyNGklmlfU+JlJYeDkZLFoCKSHmHopm01JoAIhh7u+oopqXUzcG8ZHw8oaE3Y4
 ft++ilgZ
 aHFitfESUyuCDkY8VKyZV8BbcncEskujn+KJobhQQ0WILadeHPJevw/F7+oURcpElDb7oku5zW8CedcQhiifqxkSVVYVtPGc5dsHOvVoMs9/30U2cmPm1I7dTc7W8NVHfB7TMpBmuTSmcI0RFwqRHZBSM4+w7TYUp1Lkn+rDErE140+kIXUr5B5yK5SkL0cvIE0DV6DzIRhh2zPKZvsTTxMzF6BW3BJkyh7adpIPmmgOARFb28LMQOUKrf8sQJuKT0aDXX1HIoNEEUl3uY8Atj8WjhPvKg7Mteruhl924Gwbeye8ASTRPwcBziUOCoFiY+ZYEGzNF0W9j8sk9CneooLdJ9rGDD0kv6ft4Gte3+NoAKbfAKqzs6bYAFF1LE3SzdLZDKX0HalCWeGaT/lQBV8kf1htcmqy32X5GXSbrWuNiELN8zt7bci1PT1FkgWDyBRrGPOcfdcX4/H7UOfCRCNeSg2OyAyMWBpcNnCbWdJrxGJwc03qz+qXWTaBI5GVKY92YmRCyLF2zluwVnQHvAs3k1YpNbepXgGKq3eCX2AJOkWAQlmf1BniFk6QwD4W5lq+uz8t6L9tbTkqezRmktrmBOKKH2TJH0L6BYH2k9JsjHM+/atTstiCnB5w4Eq/npsWeXVR+yaiTU946+korS7+GG5kWh3+EwjkHhQvWAZlMskE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--Apple-Webmail-42--c0eef9d3-153d-472b-9dae-53d0a30e4ff0
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: quoted-printable

Hello, I'm a new contributor working on the Linux kernel ZRAM selftests. I'=
ve prepared an improvement to tools/testing/selftests/zram/zram_lib.sh , fo=
cused on preserving device state when cleanup operations fail. I noticed th=
ere hasn't been much recent activity around this area, and I'd like to know=
 whether someone is currently reviewing ZRAM selftests changes. Could you p=
oint me to the appropriate maintainer or reviewer? Thank you for your time.=
 Best regards, Ciberspar
--Apple-Webmail-42--c0eef9d3-153d-472b-9dae-53d0a30e4ff0
Content-Type: multipart/related; type="text/html"; boundary=Apple-Webmail-86--c0eef9d3-153d-472b-9dae-53d0a30e4ff0

--Apple-Webmail-86--c0eef9d3-153d-472b-9dae-53d0a30e4ff0
Content-Type: text/html; charset=utf-8
Content-Transfer-Encoding: quoted-printable

<html><body><p data-pm-slice=3D"1 1 []"><span>Hello,</span></p><p><span>I'm=
 a new contributor working on the Linux kernel ZRAM selftests.</span></p><p=
><span>I've prepared an improvement to </span><code dir=3D"ltr"><span>tools=
/testing/selftests/zram/zram_lib.sh</span></code><span>, focused on preserv=
ing device state when cleanup operations fail.</span></p><p><span>I noticed=
 there hasn't been much recent activity around this area, and I'd like to k=
now whether someone is currently reviewing ZRAM selftests changes.</span></=
p><p><span>Could you point me to the appropriate maintainer or reviewer?</s=
pan></p><p><span>Thank you for your time.</span></p><p><span>Best regards,<=
/span><br><span>Ciberspar</span></p><div><br></div></body></html>
--Apple-Webmail-86--c0eef9d3-153d-472b-9dae-53d0a30e4ff0--

--Apple-Webmail-42--c0eef9d3-153d-472b-9dae-53d0a30e4ff0--


