Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E4AE7606A329
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 18:24:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amir.fyi header.i=@amir.fyi header.a=rsa-sha256 header.s=sig1 header.b=PTiMM6RK
Received: by kanga.kvack.org (Postfix)
	id F2D7F6B05C7; Tue,  1 Dec 2026 13:24:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EB7236B0641; Tue,  1 Dec 2026 13:24:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DA7836B0644; Tue,  1 Dec 2026 13:24:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id BEA826B05C7
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 13:24:48 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 45E29C0FF6
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 18:24:48 +0000 (UTC)
X-FDA: 85496240256.10.D8403CE
Received: from outbound.mr.icloud.com (mr-2001i-snip4-1.eps.apple.com [57.103.68.104])
	by imf31.hostedemail.com (Postfix) with ESMTP id 066CA20006
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 18:24:45 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=amir.fyi header.s=sig1 header.b=PTiMM6RK;
	spf=pass (imf31.hostedemail.com: domain of me@amir.fyi designates 57.103.68.104 as permitted sender) smtp.mailfrom=me@amir.fyi;
	dmarc=pass (policy=quarantine) header.from=amir.fyi
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796149486;
	b=E8S0nqa7CgqrzOPPcUct2zzPYYYrDPFy7rAIuzGeZbeWmtCizt4xRtfT0Tv+SeerQ2GaCp
	44tW4praEo1F1zfNy6B5Jq05sUvZOnXYxY8DL58PZVODEQASo5NUbBLgRO2ACBaXwNN5jp
	gR9KVrT1PaScqdxMHs4ecoBVrv3uUCk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796149486;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gTL7tba18a8qpaQE20SVT3GlIeyk5Jv9o+lHpTSgvV4=;
	b=pWqjfa/LWS1fTG5iPBNt88TgcC4TryN33wcQJ5cmo1mfPQappx2vBBb3bZFs3gg3/ewl7U
	/ztN8uBkYDUM8fpM2EzH7E+67ZWta77g65MSmdVTOMXvt5httpFjUqSNklVrnWoEmCSUd+
	TPI5em1OcVZ08LnYETSabryuPNrYiTM=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=amir.fyi header.s=sig1 header.b=PTiMM6RK;
	spf=pass (imf31.hostedemail.com: domain of me@amir.fyi designates 57.103.68.104 as permitted sender) smtp.mailfrom=me@amir.fyi;
	dmarc=pass (policy=quarantine) header.from=amir.fyi
Received: from outbound.mr.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-2a-100-percent-5 (Postfix) with ESMTPS id 837FB1802013;
	Tue, 01 Dec 2026 18:24:42 +0000 (UTC)
X-ICL-RepId: 01a232da-13d7-767b-b829-79ed3c0699d7
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amir.fyi; s=sig1; t=1796149484; x=1827685484; bh=gTL7tba18a8qpaQE20SVT3GlIeyk5Jv9o+lHpTSgvV4=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=PTiMM6RKDGcPBL6HulgqNolasgdXR8y708NQ9Fym+pdFlHSK+XoFQO6hXBYId3pB48Z8XZhO0zEduXlOnnaBLd5YUwAbWvfhp3SB5493ebH6o8G5h0nD7Gp4vDmQTuP0Bm4vfyaVGRHTAfTMiUyv6oCUZkSnTmXNEBu3/Hk2URg93mlCUc1n13EU+laNTu9phtmhPJTGzz827S7UekfJRX+V05PRKOvA+21HehwZlCEjFNVQtQomuFuKcJQ0Qnl64Z0cSYZQuefZTyQOXRgTD/22KjNRhDmCVktWkmEor4wINO0VI1pY15S9jTx9Ovu+GLrVKbeALWrhAYIhi2QVEw==
mail-alias-created-date: 1772325270256
Received: from archlinux.geep-firefighter.ts.net (unknown [17.156.200.36])
	by p00-icloudmta-asmtp-us-west-2a-100-percent-5 (Postfix) with ESMTPSA id 77945180018D;
	Tue, 01 Dec 2026 18:24:40 +0000 (UTC)
From: Amir Hosseini <me@amir.fyi>
To: Mike Rapoport <rppt@kernel.org>
Cc: akpm@linux-foundation.org,
	edumazet@kernel.org,
	davem@davemloft.net,
	brauner@kernel.org,
	muchun.song@linux.dev,
	linux-mm@kvack.org,
	netdev@vger.kernel.org
Subject: Re: [PATCH] mm/mm_init: don't shrink large system hash tables below low_limit
Date: Tue,  1 Dec 2026 18:24:38 +0000
Message-ID: <20261201182438.2672909-1-me@amir.fyi>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <aw7fxwCeHX5jFYW1@kernel.org>
References: <aw7fxwCeHX5jFYW1@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: m-_D4MUXgoaps9-h-BCCVhHa4Qo1RG5a
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA3MyBTYWx0ZWRfX0tUifD553w4c
 wlYDZvzEML2kZ5DFhz7imh82H0GaZ8RoGYigIN40IeyFToDxaOqkg6m4aKkwtyjHNRW6E6ZOqKv
 lDo1nojsObWo7YhG7qy7z1O1RmFFlPw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA3MyBTYWx0ZWRfXxGwF9Ub1znL5
 LVieuFx2nmb4Tpj/hGqhJn2mPJgNrpYNkY/pA9T6eBx3fJZax5LxUTfOWkcfV8xVQSpvUOVmJns
 EnEIu1mgVIlHt9OVklNZoZ9/QSazGvxqB4QNwZ7rhR7tOJDBpcMCZ62mucwTZrRzFJJDMU2iRpD
 JSHND95MD8C2XIMwsYoTbaKVjzqxmPW7f6aSYEXYEEuO//Eozn4eG30LT6lWX88SlBa6cX78vF3
 8co4ShE6Ufw2Yoy4OAaXJ6amLiQAwe4mhgITnq4cK032N/L3PI5Huut/YfJ2W7sVvvV9uowNPpt
 V5yuAFPumy95BM+61YQFh4ofD29D2bSuDCp5H9RQHy8nh4pHMJpxRfHy3UNDnY=
X-Proofpoint-ORIG-GUID: m-_D4MUXgoaps9-h-BCCVhHa4Qo1RG5a
X-Authority-Info-Out: v=2.4 cv=ceNHPXDM c=1 sm=1 tr=0 ts=6b0f10eb
 cx=c_apl:c_pps:t_out a=9mRn2PO/+PIrVdEbaIuMPg==:117
 a=9mRn2PO/+PIrVdEbaIuMPg==:17 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=fajnDIswKVxD1YtQT70F:22 a=66zDSPFCUvy2ELiaIz_N:22 a=b5V6KSrH61FdRlZ3atcA:9
X-JNJ: AAAAAAABNopltUoICY2yjC8BQlLah/uOr3eyEpmvFRHZWm/wypjeib1E6A//zQHwvtK9U9
 CIzHJrwVC/jBVL5xJQ1hs6Gyb9oIdaHUduBs4NhrexY/RbI+SSPeJAJ9ZCuv7WfEnj1aNB
 vpslC+qAj4l6vMZhzqdXipe1g6JsRoZE+j+/C42KEQW1h5xAfELDTdYDQ7pz8peHHo5xyR
 B4TTe7EdAS3qmG4lu7U/sniP3zisOHqMJ9XfS9uRNEoH5BUDh7UTyDYP+pwm18IB8WmXKg
 KHsOwEN8fFV2iRZAUjifBWgBXlvpo3kSRizHbaL4Zkqz7hrltjR8WIVbiXH/lmpUooTnD1
 rWWG4QkxR3k/EMv2aCNy4ConiqDxpqiJyFWTY8kdpSacBPMAPCUQa/viyduMUqArPVbqLJ
 b++tRMNIvhYPq16CjPiOnVAH58/Ps/qz8e2JWllbMcYtssNVMhdlV6RaTMzlhcbJnJcrF6
 ramZuoV6xFKn8qlNtSPeQWAx97TFXP/JhfvyTVLoatSa48wmkJTuyBNNjxf8KyiSqSBJ5Q
 VZExVplb1Gplz3qQ1MzDAD+N8sfwbHTl1M0jBNCorIR+3TRFr4MmbG3tmW1122r+/YM9tO
 uOmtliUgmzHa56Wx52TrsGTJ2urJAeUsRiyGFfJjp26//SnDUxsbuMRw7iRZ/QGzqtVcKw
 LkGEgWQ90aGK3QsjxR2v/5RSe3H2aNBnmbsHufUN6gf68c6h8Vtstmmx64xahu2qKAEq4j
 dpeUeKjtRVL03VFX7sN5x9r1tBXrZk8ZitWwyFixMSm9DpCjvknVLEMqJDuiEy6jqFFsNs
 Mo/GxFm/1R0K6YoZgB4qq/C/TyKXo+243ZtW/oRAmwl/NYVqElxP4ntw6fapgtVZC4Pt6N
 gS488HoCqyY5m/wz95EVA3nMQfVwpt/bR9IlJRwvMSxeYCtLHY6JV9NlRGpffAY4vex7bX
 WD7/gNsVApKAWCtCJ+M5mQewBLsP856DzwetWtzQowuJJViQ84MikzY0VA1lMNz1rzTJ0T
 BM0Byu7K3XVYN089UIG0KJT7OzMfKNXpmblYgIyDnFJulTje2YTBT9t1BcviAe7Dj8aBRo
 T9han/woabjpaE8olXsFX30WlfpM3QVx8hzsOH4ZgJGc3bqyjSZQ0m/M7t1YVaSuS5PPCa
 4WzVw4g0hj9ltktUDz3sUBn/9HdGMjAs9ibsvU4jFiUjeoNy5ia+OXFeEPTF7/wSurXM2K
 VLB5G7K9lRFPn/HvUhXC/dxRnnMi4HrNrqLuAQmINGwUU5E3ZHc3dqE84dQ7K2wSAxIuSs
 5AJmhmVDFLg6p5h48OQQEDDy6EoA==
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: 066CA20006
X-Rspam-User:
X-Stat-Signature: 1wobugy6opwyd9jyzn4xiyz149a95qps
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796149485-557721
X-HE-Meta: U2FsdGVkX1/L3U2rPeB/S5Xbxi3P6+riJsLksEf8sZ0lIIAEDJFgPHwhHGguhpyqCaZBuLhxSt/1aGiyL6POX50rzlUxj+F664b0BBmriEQG5xvvIS6kZfIYzqJFaD/2rD92ejnYAMgN26uPF6agrcFFOenNmuDhLtJX3jFytlEPSvwp/fgA42F79oagdy1JbOIkM6enzhXQK93DifhdvcqdsRu38Q1tVTv39H+bqC2LBJF6VkesRkQ3b+/92+3ShfWLDiiOuaCj0xdZ9jK1n5kYE4rxuf7CmbW/VrYWECTFLx+UzneFbwTguK9dxFEH/YTuD+66HeLDrCR/zsfoOYT53CRAakvZWPwn8MR50V0/kkL25fo7FdxMRyo+AJfOxRSvghIyHqnVaPjHQr5DiRNyEX8eWxtxEH3LEa8XMy+oHyERxw2Rcep12Kb1ZX+3wkWl6hZcpizpnLPAA7YmynKrUrzSMu8lvIXr4feVpZQTlCO/i4qumsCcmbg8YPzSlWUwMPS9n5cxELLqU0T+2mXYv7XTeyz6rqUAnw9irst2294BGsWAw8qcfqZhGeLTEtgIJMSnYdtFY+Xf0wOrnrT1kX6ROTemD7pjVG61XtIdF43qeWa/Uen+ajsGA0/mGQuWCCnBp/1zt4LPUjWpdtCwBEKx6fskpRqsvq/kuQ7gXOVUvzWsUXErtTlGzLxYM6xgBC8v+EFSQbEZdajF5v4ruYS1dC/IqwFOAQzT2GnSU42urDCANYAP1oHV2j0WYum3b6XDES4UsJYm7ltVKxgw3UGREcYG6mXkZBwX1SuYwr6dpphd5+VFKSkBrPrp7bSY0wxPjCnactqmGGmT9Mi38iBuT0caem9doen32fUfgGPbru3Y3INDmeSXy7eR2lLBY+sesFKcyZ6lmwduTGLXNo6ulaYO3WmyTAHYU4ToIlXeH+3mAirmMCBe/dG7Dss/Raps1L+z4TekkvA
 vp4qrqhA
 tyxarAiK0T4OjCf8eO6SR3ZBcjgQtUrItJFFFt7EQV3X/JL9vAOxSODBX0A8hYP5TDOE/PGuSd8X608xqOe2k3FmI/aIMfZfZ1ihHyB8QTinPmp12fZlbGUdP1L9v5b+90+xiQttg2H9S9zAO9L0ETPPijR1a/3XegwWbLF5KpEeJ9V3qUMmELBW/aw6QBhjQhjTi6j1NOBP8kVZspG1LIcJvh+MfvXqYahJW1/6/IBHhc/DDHYYelYzsnwnwxEqsF73V0ylIHKBebRyI509SDFf/x9Q7JRmXPnspXtZvW/dt4dJ/1I9CniQlIDhKPiAP3xVnxCaDZtmGVzIAqprytFFBVum0HhS8B87iaOtHnHzQebpqw4zpItB5F0gtVq6fmNMZw17HlW6m8mVIR8KGragfIxfa+YtuAksv3QA+bX3gnoES0M+0pLm76z3BtEfOWwIYOLTYWlkTwA1Mf7nz4erJg9/33K8WjPn01ZirQ9fM524gcxkypxhUd8t9/7A5MxrQLqCWKXHRCyV7rP+9x1L55w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 04:55:03PM +0200, Mike Rapoport wrote:
> Since that table is allocated in an initcall why not simply replace it with
> kvmalloc_array()?

Good idea, that's much simpler. I tested it with the same fail_page_alloc
setup and the crash is gone. I'll send a patch.

> You are right that the loop should respect the low_limit, but the entire
> alloc_large_system_hash() is quite convoluted and I believe it requires
> more drastic refactoring.

TCP is where I hit this, but UDP depends on low_limit too.
udp_lib_get_port() keeps a bitmap on the stack that assumes at least 128
slots, so if the table shrinks to 64 it writes past the end. KASAN catches
it on a bind to port 0. This is very unlikely in practice. I can send a
small patch that just stops the loop at low_limit, unless you prefer to
fold it into your cleanup.

Thanks,
Amir

