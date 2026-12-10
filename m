Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E02BC606A329
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 12:57:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=verdict.gg header.i=@verdict.gg header.a=rsa-sha256 header.s=sig1 header.b=zhsZ+PyR
Received: by kanga.kvack.org (Postfix)
	id 0E9E06B081F; Thu, 10 Dec 2026 07:57:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 09A2F6B0821; Thu, 10 Dec 2026 07:57:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ECAB46B0822; Thu, 10 Dec 2026 07:57:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id CA4556B081F
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 07:57:48 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 687CBA8266
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:57:48 +0000 (UTC)
X-FDA: 85528075416.25.E7F4394
Received: from outbound.pv.icloud.com (pv-2004e-snip4-11.eps.apple.com [57.103.65.241])
	by imf19.hostedemail.com (Postfix) with ESMTP id CA1221A000C
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:57:45 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=verdict.gg header.s=sig1 header.b=zhsZ+PyR;
	dmarc=none;
	spf=pass (imf19.hostedemail.com: domain of deliran@verdict.gg designates 57.103.65.241 as permitted sender) smtp.mailfrom=deliran@verdict.gg
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796907466;
	b=u9p/fEmOmpopkOmHeI4a6GB7/fflGfKgEtPmwo9Pf57s6VcfBsxJObg6n8BShJZkUZ7KhY
	IVnkSZRhrVNCUDOQKDZofDOLxTuYIHdNQu6x7OLaBrKYyiT7sEvt7LfmUVC02Nc/nQStHx
	uP7c7oddtDyDsbbH74BzqjnNrlYFeG8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796907466;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=x7m8yuxU8UihodyW5BxzdplGMZMLmSGVXNO4wOZjOD8=;
	b=1AxQljObrIqgU5bDYzO2qvyg4X+vjFe7Lk5O4O9iHotR0ZTDj1gG9WvVHtUf2YsCn1a7WN
	inp73y/qCBAaTJbwPMkf3UIrOWp/teBG9NJqMqHFKYRFICYKRslQ7nT0HAmBAu9PYQ/Eug
	qaqBX8SAsij0+RV+pfM1W8f5rojCy7U=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=verdict.gg header.s=sig1 header.b=zhsZ+PyR;
	dmarc=none;
	spf=pass (imf19.hostedemail.com: domain of deliran@verdict.gg designates 57.103.65.241 as permitted sender) smtp.mailfrom=deliran@verdict.gg
Received: from outbound.pv.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-1a-100-percent-8 (Postfix) with ESMTPS id 751BC180C6D0;
	Thu, 10 Dec 2026 12:57:40 +0000 (UTC)
X-ICL-RepId: 01a26007-e992-7716-8a7e-d0c0ccbff991
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=verdict.gg; s=sig1; t=1796907464; x=1828443464; bh=x7m8yuxU8UihodyW5BxzdplGMZMLmSGVXNO4wOZjOD8=; h=Mime-Version:Content-Type:Date:Message-Id:Subject:From:To:x-icloud-hme; b=zhsZ+PyR0zFHM5z74qZitFkH9ZNAC2yp6ycO5WYFoTAexxuhHp9x1/eEWmcEjA6xxCFlkMQzKhjBMMHTZ9BwoQJvjiTP3Tn4M0ntezPrDDzzVThjGkedcEJYnak8jOt+bSGi5PL1DGKPaZ/nLOovUMz91BdN93z+hf8nqptVq9RUmSqFZkSsu/hyQNr555XD73FeOO0MTBQV5nAgBHB+AVrS+b1plCRU5sZw6y6MQ4kAwQHZfAXU5mvKEehcLhR7cdmmHafGpDw9y+u67wIEAvUuH/u8i0iyFLj+PNWyq2YLxWIrAEMev5np5vdRtqo5ugnDd/pWoGK362E7aGGWXQ==
mail-alias-created-date: 1621344842221
Received: from localhost (unknown [17.156.192.29])
	by p00-icloudmta-asmtp-us-west-1a-100-percent-8 (Postfix) with ESMTPSA id 883F11802719;
	Thu, 10 Dec 2026 12:57:38 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 15:57:36 +0300
Message-Id: <DNH2J5HH2W1C.19FNPFNCNRBBJ@verdict.gg>
Cc: <akpm@linux-foundation.org>, <chengming.zhou@linux.dev>,
 <linux-kernel@vger.kernel.org>, <linux-mm@kvack.org>,
 <pedrodemargomes@gmail.com>, <xu.xin16@zte.com.cn>
Subject: Re: [RFC PATCH] mm/ksm: use checksum to speed up page comparison
From: "Vladimir Vdovin" <deliran@verdict.gg>
To: "David Hildenbrand (Arm)" <david@kernel.org>, "Vladimir Vdovin"
 <deliran@verdict.gg>
X-Mailer: aerc 0.22.0
References: <89e64c5d-f317-413e-9fa3-9b7e0a7f0f5f@kernel.org>
 <20261210101704.54507-1-deliran@verdict.gg>
 <7ea683d8-7286-4c68-9184-34cff78dc0ed@kernel.org>
In-Reply-To: <7ea683d8-7286-4c68-9184-34cff78dc0ed@kernel.org>
X-Proofpoint-GUID: FEoNBOnER4PFO9MX7If3qCtVKyanU04K
X-Proofpoint-ORIG-GUID: FEoNBOnER4PFO9MX7If3qCtVKyanU04K
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1MSBTYWx0ZWRfXyl+bGPaK7M3T
 ce5tdgZEP2V2KxZFWKwv7aTwGsnBnPpG1BCPRMKD5P7pET8igu+dD8JNT72SbfsVzab0IjDnLah
 IBJsZzSyv6ITu80zprBucFM/pUcZkg8=
X-Authority-Info-Out: v=2.4 cv=arwnmiZV c=1 sm=1 tr=0 ts=6b1aa1c6
 cx=c_apl:c_pps:t_out a=aW9mcIavGNWWFvFFKOxBSA==:117
 a=aW9mcIavGNWWFvFFKOxBSA==:17 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=c8vfPlyRl1mTKFn8zNL0:22 a=eMOhbpYSLeWYnl47yvuz:22
 a=fMU0TdURfNw7YnvI-bAA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1MSBTYWx0ZWRfX1XVqNJ2exLIz
 svYsziwI/5J0eS+DMMklMUnvHkMiDFirN1YiQPzDJ/f+DpqEs/wQ97dR+skPXCtiygyzjbzZzVP
 R4LNGfcdYN0DrtD8gmI6x4H0/PhLK/ij1UnWDU7SjvjHOKwt5QOpywkf+f2ZCoueZ0RW2LoRNdW
 I235zpyFR7LbjZdY7WksCdrGXnhxUCSjmUkAb9Re1eN8cy8Nha18Wuw/lYXobqyRYnGmtw6UcMp
 SVCIFoJC/rPWIbxVD4XooIGdju3aym+ifgFlCJMwV6BPq7IEM9FkLaN+yxcBoSvrBThMFNARAnU
 hhgG+ddnDiegX7sv++X9murqxkTKIfMbBIdW1O5wjl/oWxaWV/0vtmTqIF+W/E=
X-JNJ: AAAAAAABHIH1P/xzGGn7o+EIuZYmwXJPbwTsT6mt5dELhDgrc7cKh8d+bDQkLeKZ40WMEu
 zQtsjSfQA25IHhMnvj0tjPaiO2ubK3sKF3w+Lr3Z1QuQnDj6f6z7OyRgOUy8mat53kbZWo
 ibKLixjyaZriGLxYbkSWZxdfokiSIsOem2P9ROPwSpiXSiDZDsRb575QBfhS57G9KkTX8q
 zDq6QlLBFdIl05CjxJzwfbITQ94/ToSswLDdab9iMYtFMyac0l3bFUuxFRB8XE0IOKYPEl
 asH7djqbKejrrLU1HAIAro1muCMvNaKkRqzXZJ0pcgdQL5WPj1LOT52bZO+1U1AUrHcIod
 Zne7GzjwcESECDPBAfWAMbl6iWzEsf8sBHTbF/FYuI5OtxsiVGmQSo/5x7Q+D+20spA2Jo
 yHJ3HpAHgFzfq3Tt6uHvBDDGmGSzfj/vF+FfdZEfQawyE6sQPAuNkEsf3x3Czx7tfBDPiK
 7THG3JcyMyEP98jQxEWDuwjJfh3g7zVyDVa4XheNx782J+NoQnBElPLqVR4ig0QYNK2j+o
 L/v81hOWLvHzSnARaBzSpeye8x6hwMuufIK2ReQzVLr/Xd4znZBEhxILsZ7Ssf8FBVxOx1
 Vi/ImLatpMWZfj3yxmRZglU88GgQflQ2ZfB4Ax/aQ8sASoWflVSATjpP9QLEeU2xi5f8YF
 Z0Ugc5MxW7AAHtL5T4Q5NoSpmkrkqqYnHO6PcLWi38Umg6fD76WHi5JqhvstpjGcOkWJ81
 r8gZbmLbMkecMjzh3cAFV5xS/BhObXYGohuHhi+HfAfufMTi7OeUhXEzbR326FSBDr2FDJ
 PdlvIWf2AFjrY8ciw+jtIa2JH69V0RBZmhe/jTJqDU29/YRHIp6qLotDQDsRtmMn85/j70
 Dh63mi7ByDBaWl1qm1FxDNqZbzCaX9rJKx2uaM5WflhvFo8vsCnMIVQQ3a3AyatayaTrtA
 ivkak1k0JsJC5JrDlVCy7BTlZ19LntvL/IR50Jpv1orevyOtw3OPqyvmNf2e2pAvnsYEjk
 PNYlAf88dbLUUq+lUAQoj2k3FVsIzCVtjRl478jkahNlw+RgGHRfyl64E4GqNITlPPOe1H
 5a7dL2XEX43EhJZ0K5jZ3TJSyPgiGneiR/Sfv2A4JLo9MFbR8HhkUdeF4JRAoj5QPXEAlV
 ER3vXTrGozMfjWi6BXP9TDoLdPC3FDH3103jb39Kvn82ubD0D2Z4IKzt7HnFVD49beifjG
 0bHPoHcUuV82jFy70KaPGwVEKOphFCZypxrWBFA8GVugBvbOo9uQRe+etSY=
X-Stat-Signature: zgs515s8gct745docukqi4pt9o6yxxy1
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: CA1221A000C
X-HE-Tag: 1796907465-451357
X-HE-Meta: U2FsdGVkX1+qPpr6l+vG3wxb/DZTxt2FC0RXbVfOOFfm2noAF6pvjIvvOvjJKAI/yNdJU3BGDdTtNz/Kcd1Hz19utKDjmhKqpZsc7Q55VpXF8df5eQxbO4NGaOKWIFI2SzpBAgfT0Iq8tjVvRYSmsIJTcl9fDOj4/nKCA4EkQ1nM8brw7fLrFUUnKJz6kUActLpm00fvhPoFAbymMvzK7+JMfopO/WGQBQe2wQBQITSQQVDEVwbXVKG23LYFgrCIjY6EFKq5pLNUYPVvS5WIDxGD3kZN2FPI/6bTBkCKhJ4OQjxw718T2TniBp3ltPILk4ZeJP0M+gqgQ/P6KWyVGz9C/T2DUTd0XVigjRFWR4IRTLc6LS1dD3K8JtqIedNdJ/WyfuiO7SP8ufhS2tdtYuX4q/gwQnKjoY6WZWmhwbB1g8AhB35CQgkOTX7I83teSVSCRq7XDalRKamFpa5ET/8502hYdD04WkY5iqGGx5aQCeH51FbjFFxQTS2vspk61lCk5ttL9yXgrpbjKLISD45lp/L8QvzYeXSePKFl0aPi2TFY6vnqjoTXUHt4HXqbnLnJ5VTywXQG3T7jCKLk4kQWBMiRB5A8i/EhawOF1Z0La6y/DavoohpQ4xQYP1Ht1xYYZZbbcymjpyT+OqxtvJ4BcFiRow1KZHcbeous8tRJDeBBGhUp7TfvKCWjdoCLFjYDykNxoIX191Su/9sZhw0RKbdKEtklmX1907WVhG3Ryp/gADRku5g+UTxz8lyWK/wdsSihSkBpw1T/7Klwh/jRHxRbj0dGhUMsUpLKToR74tUiFmLb+T6Vks3QU3g08p/3miEdHtp/77tqp+AWss4QUF5HVKUhv/bmoF1i5TFNBUXvTAlYxrI1y1tGTVsN3lxVU2tFsjGqe+kLd6Za3PzpeDmoCkDFi02NF5VI8ycOjzvHWGIzE6raXtb05EW/xzk2wXvJ4TzJIq04RG0
 g8/4l9V9
 HJTYDxIRqeT5A7bkmMczHXeDsx/6yad4X+1U15n4hmOAKcfzBlZspxAbMivEb3e1d0Tqfkgfyg3QvLOj1TzOwS67vS7tATn7WlKiVAhJUPp8+rEmp7n1uJAh+xxfQfnl7TWtOXUIPw7YE3yoR3l3ZXO44tOW8sGgJjkRCTAll9kuBNATi1qt9lqUC8Qz/SKKcY/kJyjfnBaQrFSneiSfzYHYx+CQV2QAO540tPWAX7fnXtq2BVM9tfq0VCWP3hEzRjav68YNQOzRpxJtPQonsXYanFe8lWDlJsrl9M0y70x8WuCeBPkLnW4Gceg4s3aTQrYDGkizfW+grWscPSWluOYtpSp9fpz5qd2J5GLCf4uzXZi4U5Ymhd/1Bu0xvBcOzTyyRrCvgWdLyej4+PatPVudBvPw8Ounp1sShtWJfhjrW8rthIbn4N16AIkwD1MJa2wlOx+G9RhPap+nEqB4dtuOsgL8idNgzRVFhTv+xjGPAYbYhXxMrr2h0ypelrDSabAop
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 12:37:01PM +0100, David Hildenbrand (Arm) wrote:
>
> That's my fear: "ksmd CPU seconds per million pages"

On the hypervisor, pages_scanned increased by 53.4 million on the baseline =
and 56.0 million with the RFC over 15 minutes each. ksmd used 85 and 46 CPU=
 seconds, respectively. The RFC window covered ten full scans, so those cou=
nts include repeat visits to the same pages. In the small QEMU test, each t=
imed run covered 65,536 page visits. I scaled that result to a million for =
comparison.

